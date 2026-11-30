# niri session (Linux only). Colours, fonts and cursor-independent theming
# come from stylix (../../modules/shared/stylix.nix).
{
  imports = [
    ./niri
    ./waybar
    ./vicinae
    ./mako.nix
    ./awww.nix
    ./session.nix
    ./apps.nix
  ];
}
