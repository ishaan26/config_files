{
  pkgs,
  lib,
  ...
}:
let
  config = ''
    local wezterm = require 'wezterm'
    local config = wezterm.config_builder()

    -- Shell integration
    -- config.default_prog = { 'fish' }

    -- Appearance
    config.window_decorations = "INTEGRATED_BUTTONS|RESIZE|MACOS_FORCE_ENABLE_SHADOW"
    config.window_background_opacity = 0.85
    config.macos_window_background_blur = 30
    config.window_padding = {
      left = 40,
      right = 40,
      top = 40,
      bottom = 40,
    }

    config.font_size = 18.0

    -- Bell
    config.audible_bell = "Disabled"

    -- Initial Size
    config.initial_cols = 120
    config.initial_rows = 40

    -- Tab Bar
    config.use_fancy_tab_bar = false
    config.tab_bar_at_bottom = true
    config.hide_tab_bar_if_only_one_tab = true

    -- Mouse
    config.mouse_bindings = {
      {
        event = { Up = { streak = 1, button = 'Left' } },
        mods = 'NONE',
        action = wezterm.action.CompleteSelection 'ClipboardAndPrimarySelection',
      },
    }

    return config
  '';
in
{
  # Nixpkgs' aarch64-darwin wezterm is not cached and fails to build; macOS
  # installs it from Homebrew instead (../../modules/darwin/homebrew.nix).
  programs.wezterm = lib.mkIf pkgs.stdenv.hostPlatform.isLinux {
    enable = true;
    enableBashIntegration = true;
    enableZshIntegration = true;
    extraConfig = config;
  };

  xdg.configFile = lib.mkIf pkgs.stdenv.hostPlatform.isDarwin {
    "wezterm/wezterm.lua".text = config;
  };
}
