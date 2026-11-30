# Builders for the three kinds of configuration this flake produces.
#
# Every module receives these extra arguments:
#   inputs    flake inputs (inputs.awww, inputs.nixpkgs, ...)
#   user      the identity record from ../users
#   hostName  the machine name, e.g. "Paimon"
{ inputs }:
let
  inherit (inputs)
    nixpkgs
    nix-darwin
    home-manager
    stylix
    ;

  user = import ../users/ishaan.nix;

  isDarwin = nixpkgs.lib.hasSuffix "darwin";
  homeDirectory = system: (if isDarwin system then "/Users/" else "/home/") + user.username;

  specialArgs = hostName: system: {
    inherit inputs hostName;
    user = user // {
      home = homeDirectory system;
    };
  };
in
{
  inherit user;

  # NixOS system. `modules` holds the host directory (hardware + extras).
  mkNixos =
    {
      hostName,
      system,
      modules ? [ ],
    }:
    nixpkgs.lib.nixosSystem {
      specialArgs = specialArgs hostName system;
      modules = [
        stylix.nixosModules.stylix
        ../modules/nixos
        {
          networking.hostName = hostName;
          nixpkgs.hostPlatform = system;
        }
      ]
      ++ modules;
    };

  # nix-darwin system.
  mkDarwin =
    {
      hostName,
      system,
      modules ? [ ],
    }:
    nix-darwin.lib.darwinSystem {
      specialArgs = specialArgs hostName system;
      modules = [
        stylix.darwinModules.stylix
        ../modules/darwin
        {
          networking.hostName = hostName;
          networking.computerName = hostName;
          system.defaults.smb.NetBIOSName = hostName;
          nixpkgs.hostPlatform = system;
        }
      ]
      ++ modules;
    };

  # Standalone home-manager configuration (`nh home switch`). It is kept
  # separate from the system so user-level changes never need sudo.
  mkHome =
    {
      hostName,
      system,
      modules ? [ ],
    }:
    home-manager.lib.homeManagerConfiguration {
      pkgs = import nixpkgs {
        inherit system;
        config.allowUnfree = true;
      };
      extraSpecialArgs = specialArgs hostName system;
      modules = [
        stylix.homeModules.stylix
        ../home
        (if isDarwin system then ../home/darwin.nix else ../home/linux.nix)
      ]
      ++ modules;
    };
}
