{
  pkgs,
  user,
  ...
}:
{
  nixpkgs.config.allowUnfree = true;

  nix.settings = {
    experimental-features = [
      "nix-command"
      "flakes"
    ];

    # Order matters: fastest/most-available is tried first.
    # cache.nixos.org is a Cloudflare-fronted global CDN; the TUNA mirror is a
    # fallback for when it is unreachable.
    substituters = [
      "https://cache.nixos.org"
      "https://nix-community.cachix.org"
      "https://mirrors.tuna.tsinghua.edu.cn/nix-channels/store"
    ];
    # Mirrors serve NARs signed by cache.nixos.org, so its key covers them.
    trusted-public-keys = [
      "cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY="
      "nix-community.cachix.org-1:mB9FSh9fq2RdCj25FwV5K0p1ecExfi08SRi9Hs9PbBQ="
    ];

    # Members of wheel can already become root; trusting them lets flakes'
    # `nixConfig` add binary caches for dev shells.
    trusted-users = [
      "root"
      "@wheel"
    ];

    # Give up on an unreachable cache quickly instead of stalling builds.
    connect-timeout = 5;

    http-connections = 128;
    max-substitution-jobs = 128;
    max-jobs = "auto";

    # Keep devshell dependencies alive for nix-direnv cache reuse.
    keep-outputs = true;
    keep-derivations = true;
  };

  # Run unpatched dynamically linked binaries (downloaded toolchains, LSPs, ...).
  programs.nix-ld = {
    enable = true;
    libraries = [ pkgs.stdenv.cc.cc.lib ];
  };

  # nh: nicer rebuilds (`nh os switch`) and the store garbage collector.
  # Cleaning here covers system *and* user profiles, so home-manager does not
  # run its own cleaner on NixOS.
  programs.nh = {
    enable = true;
    flake = "${user.home}/${user.configRepo}/nixos-config";
    clean = {
      enable = true;
      extraArgs = "--keep-since 4d --keep 3";
    };
  };
  nix.optimise.automatic = true;
}
