{pkgs, ...}: {
  # System packages
  environment.systemPackages = with pkgs; [
    fish
    git
    wget
    gnupg
    pinentry_mac
    gnumake
  ];

  # Homebrew integration (for GUI apps not in nixpkgs)
  homebrew = {
    enable = true;
    onActivation = {
      autoUpdate = true;
      upgrade = true;
      cleanup = "none";
      # --force-cleanup is incompatible with cleanup = "none" (brew rejects it)
    };

    # Add this to see more output
    global.brewfile = true;

    # Mac App Store apps (requires you to be signed in to the App Store)
    masApps = {
      "Dropover" = 1355679052;
      "WhatsApp Messenger" = 310633997;
      "Xcode" = 497799835;
      "Bitwarden" = 1352778147;
    };

    # GUI Apps
    casks = [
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
      # beta channel: the stable `thaw` cask hard-conflicts with the installed
      # `thaw@beta` ("Cask 'thaw' conflicts with 'thaw@beta'") and fails activation.
      "thaw@beta"
      "iina"
      "spacedrive"
      "keka"
      "openlogi"

      # Developer tools
      "github"
      "orbstack"
      "antigravity"
      "visual-studio-code"
      "zed"
    ];

    # CLI tools
    brews = [
      "imageoptim-cli"
      "neovim"
      "llama.cpp"
    ];
  };

  # Fonts (system-wide)
  fonts.packages = with pkgs; [
    nerd-fonts.jetbrains-mono
    nerd-fonts.fira-code
    nerd-fonts.iosevka-term
    nerd-fonts.space-mono
  ];
}
