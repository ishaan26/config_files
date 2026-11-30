# System-wide packages: only what root, the greeter or recovery needs.
# User software belongs in ../../home.
{ pkgs, ... }:
{
  environment.systemPackages = with pkgs; [
    (sddm-astronaut.override { embeddedTheme = "astronaut"; })

    # Essentials
    fish
    git
    neovim
    wget
    gnupg
    pinentry-curses
    gnumake
    unzip

    # Audio
    wireplumber
    pavucontrol

    # Desktop helpers
    networkmanagerapplet
    nautilus

    # Filesystems
    ntfs3g
    exfat
  ];
}
