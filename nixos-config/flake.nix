{
  description = "Ishaan's NixOS and nix-darwin configuration";

  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/nixpkgs-unstable";

    nix-darwin = {
      url = "github:nix-darwin/nix-darwin/master";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    home-manager = {
      url = "github:nix-community/home-manager";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    # Themes. Stylix is a module-only flake, so following our nixpkgs is safe.
    stylix = {
      url = "github:nix-community/stylix";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    # Wallpapers. Do NOT follow nixpkgs: awww builds from source and pins its
    # own nixpkgs + rust-overlay for a known-good build.
    awww.url = "git+https://codeberg.org/LGFae/awww";
  };

  outputs =
    { nixpkgs, ... }@inputs:
    let
      inherit (import ./lib { inherit inputs; })
        user
        mkNixos
        mkDarwin
        mkHome
        ;

      systems = [
        "x86_64-linux"
        "aarch64-linux"
        "aarch64-darwin"
      ];
      forAllSystems = f: nixpkgs.lib.genAttrs systems (system: f nixpkgs.legacyPackages.${system});

      # Each machine is declared once; its system and home configurations
      # are both generated from this table.
      hosts = {
        # Desktop: Ryzen + RX 7900 XT, niri.
        Paimon = {
          kind = "nixos";
          system = "x86_64-linux";
        };
        # ARM Linux machine (shares the desktop session with Paimon).
        Vetala = {
          kind = "nixos";
          system = "aarch64-linux";
        };
        # Apple Silicon Mac. (nixpkgs 26.11 dropped x86_64-darwin; an Intel
        # Mac would need nixpkgs pinned to "nixpkgs-26.05-darwin".)
        Noir = {
          kind = "darwin";
          system = "aarch64-darwin";
        };
      };

      hostArgs = name: host: {
        hostName = name;
        inherit (host) system;
        modules = [ ./hosts/${nixpkgs.lib.toLower name} ];
      };

      hostHomeArgs =
        name: host:
        let
          extra = ./hosts/${nixpkgs.lib.toLower name}/home.nix;
        in
        {
          hostName = name;
          inherit (host) system;
          modules = nixpkgs.lib.optional (builtins.pathExists extra) extra;
        };

      ofKind = kind: nixpkgs.lib.filterAttrs (_: h: h.kind == kind) hosts;
    in
    {
      nixosConfigurations = builtins.mapAttrs (n: h: mkNixos (hostArgs n h)) (ofKind "nixos");
      darwinConfigurations = builtins.mapAttrs (n: h: mkDarwin (hostArgs n h)) (ofKind "darwin");

      homeConfigurations = nixpkgs.lib.mapAttrs' (
        n: h: nixpkgs.lib.nameValuePair "${user.username}@${n}" (mkHome (hostHomeArgs n h))
      ) hosts;

      # `nix fmt`
      formatter = forAllSystems (pkgs: pkgs.nixfmt-tree);

      # `nix flake check`: formatting and lint. (Evaluation of every host is
      # checked by `nix flake check` itself.)
      checks = forAllSystems (pkgs: {
        lint =
          pkgs.runCommandLocal "lint"
            {
              nativeBuildInputs = [
                pkgs.nixfmt-tree
                pkgs.statix
                pkgs.deadnix
              ];
            }
            ''
              cd ${./.}
              treefmt --ci --tree-root . --no-cache
              statix check .
              deadnix --fail .
              touch $out
            '';
      });

      # `nix develop`: tooling for working on this repository.
      devShells = forAllSystems (pkgs: {
        default = pkgs.mkShellNoCC {
          packages = with pkgs; [
            nixd
            nixfmt-tree
            statix
            deadnix
            nh
            nix-diff
            nvd
          ];
        };
      });
    };
}
