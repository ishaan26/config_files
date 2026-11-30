# Ghostty is the primary terminal (dock, waybar popups, niri Mod+Return);
# the others are kept configured and themed for testing.
{
  imports = [
    ./ghostty.nix
    ./alacritty.nix
    ./kitty.nix
    ./wezterm.nix
  ];
}
