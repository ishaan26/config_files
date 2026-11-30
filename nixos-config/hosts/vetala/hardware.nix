# PLACEHOLDER hardware profile for Vetala.
#
# It mounts the partitions by the labels ../../install.sh creates (`nixos`
# and `boot`), so the configuration evaluates and a machine installed with
# that script can boot. On the real machine, replace this file with the
# output of `nixos-generate-config --show-hardware-config` (install.sh does
# that automatically) and commit it.
{ modulesPath, ... }:
{
  imports = [ (modulesPath + "/installer/scan/not-detected.nix") ];

  boot.initrd.availableKernelModules = [
    "nvme"
    "xhci_pci"
    "usbhid"
    "usb_storage"
    "sd_mod"
  ];

  fileSystems."/" = {
    device = "/dev/disk/by-label/nixos";
    fsType = "ext4";
  };

  fileSystems."/boot" = {
    device = "/dev/disk/by-label/boot";
    fsType = "vfat";
    options = [
      "fmask=0077"
      "dmask=0077"
    ];
  };
}
