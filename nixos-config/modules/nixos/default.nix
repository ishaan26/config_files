# Settings shared by every NixOS machine. Host-specific hardware lives in
# ../../hosts/<name>.
{
  imports = [
    ../shared/stylix.nix
    ./nix.nix
    ./boot.nix
    ./locale.nix
    ./networking.nix
    ./users.nix
    ./audio.nix
    ./desktop.nix
    ./hardware.nix
    ./security.nix
    ./packages.nix
  ];
}
