# Settings shared by every macOS machine. Host-specific bits live in
# ../../hosts/<name>.
{ pkgs, user, ... }:
{
  imports = [
    ../shared/stylix.nix
    ./defaults.nix
    ./homebrew.nix
    ./packages.nix
  ];

  # Nix itself is installed and managed by Determinate Nix, so nix-darwin must
  # not touch nix.conf or the daemon. (This also means `nix.*` options are
  # unavailable here.)
  nix.enable = false;
  nixpkgs.config.allowUnfree = true;

  system.primaryUser = user.username;
  users.users.${user.username} = {
    description = user.fullName;
    shell = pkgs.fish;
    inherit (user) home;
  };

  programs.fish.enable = true;
  environment.shells = [ pkgs.fish ];

  # sudo via Touch ID.
  security.pam.services.sudo_local.touchIdAuth = true;

  programs.gnupg.agent = {
    enable = true;
    enableSSHSupport = true;
  };
}
