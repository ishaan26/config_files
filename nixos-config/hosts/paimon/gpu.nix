# Radeon RX 7900 XT (gfx1100) with ROCm compute. The CPU also has an iGPU
# (gfx1036) that ROCm does not support; it is hidden per-process in ./home.nix.
{ pkgs, ... }:
{
  # Load amdgpu early so the console and SDDM come up on the dGPU.
  hardware.amdgpu.initrd.enable = true;
  # Unlock all PowerPlay features (overclocking/undervolting tools need it).
  boot.kernelParams = [ "amdgpu.ppfeaturemask=0xffffffff" ];

  hardware.graphics.extraPackages = with pkgs.rocmPackages; [
    clr
    hipblas
    rocblas
  ];
}
