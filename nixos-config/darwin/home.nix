{config, ...}: {
  imports = [
    ../common/terminal
    ../common/dev
    ../common/neovim
  ];

  # Astronvim cannot be replaced
  stylix.targets.neovim.enable = false;

  # Rofi was replaced by vicinae. Stylix auto-enables its rofi target, which
  # still writes the deprecated `programs.rofi.font`/`.theme` options and spams
  # every rebuild with rename warnings.
  stylix.targets.rofi.enable = false;

  home.username = "ishaan";
  home.homeDirectory = "/Users/ishaan"; # macOS uses /Users, not /home!
  home.stateVersion = "25.11";

  # Let Home Manager install and manage itself
  programs.home-manager.enable = true;

  # nh wrapper for nix commands
  programs.nh = {
    enable = true;
    clean.enable = true;
    clean.extraArgs = "--keep-since 4d --keep 3";
    flake = "${config.home.homeDirectory}/Documents/Github/config_files/nixos-config"; # sets NH_OS_FLAKE variable for you
  };

  # macOS-specific session variables
  home.sessionVariables = {
    # Disable analytics
    HOMEBREW_NO_ANALYTICS = "1";
  };
}
