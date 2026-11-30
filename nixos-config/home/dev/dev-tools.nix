{
  pkgs,
  lib,
  ...
}:
{
  home.packages =
    with pkgs;
    [
      #####################################
      # Language tools
      #####################################
      # Rust
      rustup
      cargo-update

      # Go
      go

      # Web
      nodejs
      bun
      svelte-language-server

      # Python (uv manages venvs and tools; `python -m venv` is built in)
      python313
      python313Packages.pip
      uv

      # Nix
      nixd
      deadnix
      statix

      # Java (For Android development)
      jdk21

      #####################################
      # Build tools
      #####################################
      cmake
      curl

      #####################################
      # Cli tools
      #####################################
      gh
      hyperfine
      android-tools

      #####################################
      # Debugging tools
      #####################################
      lldb
    ]
    ++ lib.optionals pkgs.stdenv.hostPlatform.isLinux [
      # Linux-only tools
      gdb
      gcc

      #####################################
      # GUI tools
      #####################################
      github-desktop
    ];
}
