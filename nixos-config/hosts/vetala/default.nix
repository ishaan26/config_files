# Vetala: aarch64 Linux machine running the same desktop as Paimon.
{
  imports = [ ./hardware.nix ];

  # Release of the first install; never bump it (see `man configuration.nix`).
  system.stateVersion = "25.11";
}
