# Paimon-only user packages: things that need x86_64 or the AMD GPU.
{ pkgs, ... }:
{
  home.packages = with pkgs; [
    # No aarch64-linux build exists.
    discord

    # GPU monitor opened by the waybar GPU chip.
    nvtop

    # Local LLM inference on ROCm. Wrapped to hide the unsupported iGPU
    # (gfx1036) from ROCm; only the RX 7900 XT (gfx1100) is used.
    (symlinkJoin {
      name = "ollama-rocm-wrapped";
      buildInputs = [ makeWrapper ];
      paths = [ ollama-rocm ];
      postBuild = ''
        for bin in $out/bin/*; do
          wrapProgram "$bin" \
            --set ROCR_VISIBLE_DEVICES "0" \
            --set HSA_OVERRIDE_GFX_VERSION "11.0.0" \
            --set HIP_VISIBLE_DEVICES "0"
        done
      '';
    })
    (llama-cpp.override { rocmSupport = true; })
  ];
}
