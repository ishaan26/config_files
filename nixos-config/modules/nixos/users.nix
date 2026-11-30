{ pkgs, user, ... }:
{
  # Set a password with `passwd` after the first boot.
  users.users.${user.username} = {
    isNormalUser = true;
    description = user.fullName;
    extraGroups = [
      "networkmanager"
      "wheel"
      "video"
      "render"
      "audio"
      "input"
    ];
    shell = pkgs.fish;
  };

  programs.fish.enable = true;
}
