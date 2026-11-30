# Wayland desktop: niri behind SDDM. User-level pieces (bar, launcher,
# notifications, wallpaper) are in ../../home/desktop.
#
# services.xserver is intentionally not enabled: the session is pure Wayland
# (niri spawns xwayland-satellite for X apps) and SDDM runs its Wayland greeter.
{
  lib,
  pkgs,
  ...
}:
let
  cursor = {
    name = "Bibata-Modern-Classic";
    size = 24;
  };
in
{
  programs.niri.enable = true;

  services.displayManager.sddm = {
    enable = lib.mkForce true;
    package = pkgs.kdePackages.sddm;
    autoNumlock = true;
    wayland.enable = true;
    enableHidpi = true;
    theme = "sddm-astronaut-theme";
    settings = {
      Theme = {
        Current = "sddm-astronaut-theme";
        CursorTheme = cursor.name;
        CursorSize = cursor.size;
      };
      General.GreeterEnvironment = "XCURSOR_THEME=${cursor.name},XCURSOR_SIZE=${toString cursor.size}";
    };
    extraPackages = with pkgs; [
      kdePackages.qtsvg
      kdePackages.qtvirtualkeyboard
      kdePackages.qtmultimedia
      bibata-cursors
    ];
  };

  # The niri module wires xdg-desktop-portal-gnome (screencast); the GTK
  # portal provides file choosers.
  xdg.portal.extraPortals = [ pkgs.xdg-desktop-portal-gtk ];

  # Polkit authentication agent (GTK4, Wayland-native) as a user service
  # bound to graphical-session.target.
  security.polkit.enable = true;
  security.soteria.enable = true;

  # GTK apps store their settings in dconf.
  programs.dconf.enable = true;

  # Removable drives (automount, trash, MTP in file managers).
  services.devmon.enable = true;
  services.gvfs.enable = true;
  services.udisks2.enable = true;

  services.printing.enable = true;

  stylix.icons = {
    enable = true;
    package = pkgs.papirus-icon-theme;
    dark = "Papirus-Dark";
    light = "Papirus-Light";
  };
}
