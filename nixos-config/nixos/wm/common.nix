{ pkgs, ... }:

{
  # Common packages shared between Niri
  home.packages = with pkgs; [
    # Screenshot utilities
    grim
    slurp

    # Clipboard
    wl-clipboard

    # Wallpaper
    swaybg

    # Media/brightness control
    playerctl
    brightnessctl

    # GUI for the waybar bluetooth module (bluetoothctl-driven bar chip opens
    # blueman-manager)
    blueman

    # XWayland support
    xwayland-satellite

    # Fonts - individual nerd-fonts packages (NixOS 24.05+)
    nerd-fonts.jetbrains-mono
    nerd-fonts.fira-code
  ];

  # Set cursor theme
  home.pointerCursor = {
    enable = true;
    name = "Bibata-Modern-Classic";
    package = pkgs.bibata-cursors;
    size = 20;
    gtk.enable = true;
  };

  # Session variables for Wayland
  # NOTE: GDK_BACKEND / XDG_SESSION_TYPE are deliberately not set here:
  # niri and the xdg-desktop-portal set them, and a global GDK_BACKEND
  # override breaks the portal file-chooser dialogs.
  home.sessionVariables = {
    NIXOS_OZONE_WL = "1";
    MOZ_ENABLE_WAYLAND = "1";
    QT_QPA_PLATFORM = "wayland;xcb";
    SDL_VIDEODRIVER = "wayland";
  };
}
