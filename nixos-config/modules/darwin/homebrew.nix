# Homebrew, for GUI apps and Mac App Store apps that nixpkgs does not ship
# (or ships badly) on macOS. Prefer nixpkgs/home-manager for CLI tools.
{
  homebrew = {
    enable = true;
    onActivation = {
      autoUpdate = true;
      upgrade = true;
      # Apps removed from these lists are left installed. Switch to "zap" to
      # make this list authoritative.
      cleanup = "none";
    };

    # Write a Brewfile so `brew bundle` shows what is managed.
    global.brewfile = true;

    # Requires being signed in to the App Store.
    masApps = {
      "Dropover" = 1355679052;
      "WhatsApp Messenger" = 310633997;
      "Xcode" = 497799835;
    };

    casks = [
      # Apps
      "zen"
      "brave-browser"
      "discord"
      "imageoptim"
      "google-drive"
      "macs-fan-control"
      "stats"
      "libreoffice"
      "steam"
      "blender"
      # Beta channel: the stable `thaw` cask hard-conflicts with the
      # installed `thaw@beta` and fails activation.
      "thaw@beta"
      "iina"
      "spacedrive"
      "keka"
      "openlogi"
      "mole-app"
      "bitwarden"
      "wezterm"

      # Developer tools
      "github"
      "orbstack"
      "antigravity"
      "visual-studio-code"
      "zed"
      # Migrated from homebrew/core formula to cask upstream.
      "codex"
    ];

    brews = [
      # Required by `masApps` in the generated Brewfile.
      "mas"
      "imageoptim-cli"
      # Neovim comes from home-manager (programs.neovim), with its providers.
      "llama.cpp"
    ];
  };
}
