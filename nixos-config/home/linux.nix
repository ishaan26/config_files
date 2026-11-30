# Linux (NixOS) home: the niri desktop and GUI apps.
{ pkgs, ... }:
{
  imports = [ ./desktop ];

  stylix.icons = {
    enable = true;
    package = pkgs.papirus-icon-theme;
    dark = "Papirus-Dark";
    light = "Papirus-Light";
  };
}
