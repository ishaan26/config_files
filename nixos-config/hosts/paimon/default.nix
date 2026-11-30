# Paimon: x86_64 desktop, Ryzen CPU + Radeon RX 7900 XT.
{
  imports = [
    ./hardware.nix
    ./gpu.nix
  ];

  # Release of the first install; never bump it (see `man configuration.nix`).
  system.stateVersion = "25.11";
}
