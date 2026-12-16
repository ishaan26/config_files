{ pkgs, ... }:
{
  stylix = {
    enable = true;
    # Stylix master lags nixpkgs-unstable's release bump after each branch-off.
    enableReleaseChecks = false;

    base16Scheme = "${pkgs.base16-schemes}/share/themes/0x96f.yaml";
    image = ../../wallpaper.png;
    polarity = "dark";

    fonts = {
      serif = {
        package = pkgs.aleo-fonts;
        name = "Aleo";
      };

      sansSerif = {
        package = pkgs.noto-fonts-cjk-sans;
        name = "Noto Sans CJK JP";
      };

      monospace = {
        package = pkgs.nerd-fonts.jetbrains-mono;
        name = "JetBrainsMono Nerd Font";
      };
      emoji = {
        package = pkgs.noto-fonts-emoji-blob-bin;
        name = "Noto Color Emoji";
      };
    };
  };
}
