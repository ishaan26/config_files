# Home-manager configuration shared by every machine. The platform module
# (./linux.nix or ./darwin.nix) and an optional ../hosts/<name>/home.nix are
# added by mkHome in ../lib.
{
  pkgs,
  user,
  ...
}:
{
  imports = [
    ../modules/shared/stylix.nix
    ./shell
    ./terminals
    ./dev
    ./neovim
  ];

  home = {
    inherit (user) username;
    homeDirectory = user.home;

    # Release of the first activation; never bump it.
    stateVersion = "25.11";

    # nixpkgs-unstable and home-manager master bump their release numbers at
    # different times around each branch-off, which makes this check warn
    # spuriously.
    enableNixpkgsReleaseCheck = false;
  };

  programs.home-manager.enable = true;

  # AstroNvim ships its own colours (see ./neovim for the stylix palette).
  stylix.targets.neovim.enable = false;
  # Rofi was replaced by vicinae. Stylix auto-enables its rofi target, which
  # still writes the deprecated `programs.rofi.font`/`.theme` options.
  stylix.targets.rofi.enable = false;

  # nh wraps nix commands (`nh home switch`, `nh os switch`, ...).
  programs.nh = {
    enable = true;
    flake = "${user.home}/${user.configRepo}/nixos-config";
    # On NixOS the system-level nh cleaner already collects user profiles.
    clean = {
      enable = pkgs.stdenv.hostPlatform.isDarwin;
      extraArgs = "--keep-since 4d --keep 3";
    };
  };
}
