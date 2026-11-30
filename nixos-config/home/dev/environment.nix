{
  # Per-project dev shells: `use flake` in .envrc, cached by nix-direnv.
  programs.direnv = {
    enable = true;
    nix-direnv.enable = true; # Caches nix-shell

    # No auto-allow list: a cloned repo's .envrc only runs after an explicit
    # `direnv allow`.
  };

  home.sessionVariables = {
    # Rust
    CARGO_HOME = "$HOME/.cargo";
    CARGO_TARGET_DIR = "$HOME/.cargo/target-dump";
    RUSTUP_HOME = "$HOME/.rustup";
  };
}
