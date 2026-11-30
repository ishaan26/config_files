{
  # The hostname is set from the host table in flake.nix.
  networking.networkmanager.enable = true;

  # The firewall is on by default; open ports per host when needed:
  #   networking.firewall.allowedTCPPorts = [ ... ];
}
