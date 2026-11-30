# System-wide packages and fonts. User software belongs in ../../home.
{ pkgs, ... }:
{
  environment.systemPackages = with pkgs; [
    fish
    git
    wget
    gnupg
    pinentry_mac
    gnumake
  ];

  fonts.packages = with pkgs.nerd-fonts; [
    jetbrains-mono
    fira-code
    iosevka-term
    space-mono
  ];
}
