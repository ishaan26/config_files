{
  hardware.graphics.enable = true;

  # Compressed swap in RAM, used before the disk swap partition.
  zramSwap.enable = true;

  # Waybar's bluetooth module and blueman talk to BlueZ over D-Bus.
  hardware.bluetooth = {
    enable = true;
    powerOnBoot = true;
  };
}
