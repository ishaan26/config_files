#!/usr/bin/env bash
# =============================================================================
# NixOS installer for this flake. Run from the NixOS live ISO, as root.
#
#   sudo ./install.sh
#
# What it does:
#   1. Wipes the chosen disk and creates  ESP (1 GiB, label "boot"),
#      optional swap (label "swap") and an ext4 root (label "nixos").
#   2. Clones the config repo into the new user's home.
#   3. Writes the generated hardware profile to hosts/<host>/hardware.nix.
#   4. Runs nixos-install for the chosen host and sets the user's password.
#
# UEFI only: the configuration boots with systemd-boot.
# =============================================================================
set -euo pipefail

GITHUB_REPO="https://github.com/ishaan26/config_files"
FLAKE_SUBDIR="nixos-config"
REPO_SUBDIR="Documents/Github/config_files" # relative to the user's home
DEFAULT_HOST="Paimon"
DEFAULT_USER="ishaan"

RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
BLUE='\033[0;34m'
NC='\033[0m'
log() { echo -e "${GREEN}[$(date +'%H:%M:%S')]${NC} $*"; }
info() { echo -e "${BLUE}[INFO]${NC}  $*"; }
warn() { echo -e "${YELLOW}[WARN]${NC}  $*"; }
die() {
  echo -e "${RED}[ERROR]${NC} $*" >&2
  exit 1
}

nixcmd() { nix --extra-experimental-features "nix-command flakes" "$@"; }

# Partition N of a disk: nvme0n1 -> nvme0n1p1, sda -> sda1.
part() {
  case "$1" in
  *[0-9]) echo "${1}p$2" ;;
  *) echo "${1}$2" ;;
  esac
}

# ─── Preflight ───────────────────────────────────────────────────────────────
[[ $EUID -eq 0 ]] || die "Run as root (sudo ./install.sh)."
[[ -d /sys/firmware/efi ]] || die "Not booted in UEFI mode. Enable UEFI and boot the ISO again."
ping -c 1 -W 5 nixos.org &>/dev/null || die "No network connectivity."
log "Network OK"

# ─── Questions ───────────────────────────────────────────────────────────────
echo
lsblk -d -o NAME,SIZE,TYPE,MODEL | grep -E 'disk|NAME'
echo
read -rp "Disk to install to (e.g. nvme0n1, sda): " DISK_NAME
DISK="/dev/${DISK_NAME}"
[[ -b "$DISK" ]] || die "$DISK is not a block device."

read -rp "Swap size in GiB (0 for none) [16]: " SWAP_SIZE
SWAP_SIZE=${SWAP_SIZE:-16}
[[ "$SWAP_SIZE" =~ ^[0-9]+$ ]] || die "Invalid swap size."

read -rp "Host (a nixosConfigurations name in flake.nix) [${DEFAULT_HOST}]: " HOST
HOST=${HOST:-$DEFAULT_HOST}
HOST_DIR="hosts/$(echo "$HOST" | tr '[:upper:]' '[:lower:]')"

read -rp "Username [${DEFAULT_USER}]: " TARGET_USER
TARGET_USER=${TARGET_USER:-$DEFAULT_USER}

REPO_DIR="/mnt/home/${TARGET_USER}/${REPO_SUBDIR}"
FLAKE_DIR="${REPO_DIR}/${FLAKE_SUBDIR}"

echo
echo "  Disk:      $DISK  (ALL DATA WILL BE DESTROYED)"
echo "  Swap:      ${SWAP_SIZE} GiB"
echo "  Host:      $HOST"
echo "  User:      $TARGET_USER"
echo "  Config:    $GITHUB_REPO -> ${REPO_DIR#/mnt}"
echo
lsblk "$DISK"
echo
read -rp "Type 'YES' to wipe $DISK and install: " CONFIRM
[[ "$CONFIRM" == "YES" ]] || die "Cancelled."

# ─── Partition, format, mount ────────────────────────────────────────────────
log "Partitioning $DISK"
wipefs -af "$DISK"
parted -s "$DISK" -- mklabel gpt
parted -s "$DISK" -- mkpart ESP fat32 1MiB 1GiB
parted -s "$DISK" -- set 1 esp on
if ((SWAP_SIZE > 0)); then
  SWAP_END="$((1 + SWAP_SIZE))GiB"
  parted -s "$DISK" -- mkpart swap linux-swap 1GiB "$SWAP_END"
  parted -s "$DISK" -- mkpart root ext4 "$SWAP_END" 100%
  BOOT_PART=$(part "$DISK" 1)
  SWAP_PART=$(part "$DISK" 2)
  ROOT_PART=$(part "$DISK" 3)
else
  parted -s "$DISK" -- mkpart root ext4 1GiB 100%
  BOOT_PART=$(part "$DISK" 1)
  ROOT_PART=$(part "$DISK" 2)
fi
udevadm settle

log "Formatting"
mkfs.fat -F 32 -n boot "$BOOT_PART"
mkfs.ext4 -F -L nixos "$ROOT_PART"
if ((SWAP_SIZE > 0)); then
  mkswap -L swap "$SWAP_PART"
  swapon "$SWAP_PART"
fi
udevadm settle

log "Mounting"
mount /dev/disk/by-label/nixos /mnt
mkdir -p /mnt/boot
mount -o umask=077 /dev/disk/by-label/boot /mnt/boot

# ─── Configuration ───────────────────────────────────────────────────────────
log "Cloning $GITHUB_REPO"
mkdir -p "$(dirname "$REPO_DIR")"
nixcmd shell nixpkgs#git -c git clone "$GITHUB_REPO" "$REPO_DIR"
[[ -f "$FLAKE_DIR/flake.nix" ]] || die "flake.nix not found in $FLAKE_DIR"

if [[ "$TARGET_USER" != "$DEFAULT_USER" ]]; then
  log "Setting username to $TARGET_USER in users/ishaan.nix"
  sed -i "s/username = \"${DEFAULT_USER}\";/username = \"${TARGET_USER}\";/" "$FLAKE_DIR/users/ishaan.nix"
fi

[[ -d "$FLAKE_DIR/$HOST_DIR" ]] ||
  die "$HOST_DIR does not exist. Add the host to flake.nix and create $HOST_DIR/default.nix first."

log "Writing hardware profile to $HOST_DIR/hardware.nix"
nixos-generate-config --root /mnt --show-hardware-config >"$FLAKE_DIR/$HOST_DIR/hardware.nix"
# Flakes only see files tracked by git.
nixcmd shell nixpkgs#git -c git -C "$REPO_DIR" add -A "$FLAKE_SUBDIR"

# ─── Install ─────────────────────────────────────────────────────────────────
log "Installing nixosConfigurations.$HOST"
nixos-install --flake "${FLAKE_DIR}#${HOST}" --no-root-passwd

log "Fixing ownership of /home/$TARGET_USER"
nixos-enter --root /mnt -c "chown -R ${TARGET_USER}:users /home/${TARGET_USER}"

log "Set a password for $TARGET_USER"
until nixos-enter --root /mnt -c "passwd ${TARGET_USER}"; do warn "Try again."; done

echo
log "Installation complete."
info "Root login is disabled; use sudo as $TARGET_USER."
info "After rebooting:"
info "  1. Commit ${FLAKE_SUBDIR}/${HOST_DIR}/hardware.nix in ~/${REPO_SUBDIR}"
info "  2. Apply the user config: nh home switch"
