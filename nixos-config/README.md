# nixos-config

NixOS, nix-darwin and home-manager configuration for three machines, built
from one flake.

| Host   | Platform       | System config                 | Home config     |
| ------ | -------------- | ----------------------------- | --------------- |
| Paimon | x86_64-linux   | `nixosConfigurations.Paimon`  | `ishaan@Paimon` |
| Vetala | aarch64-linux  | `nixosConfigurations.Vetala`  | `ishaan@Vetala` |
| Noir   | aarch64-darwin | `darwinConfigurations.Noir`   | `ishaan@Noir`   |

Home-manager runs standalone, so user-level changes never need sudo.

## Layout

```
flake.nix            inputs, host table, formatter/checks/devShell
lib/                 mkNixos / mkDarwin / mkHome builders
users/ishaan.nix     identity: username, name, email, signing key, repo path
hosts/<name>/        per-machine: default.nix (stateVersion, imports),
                     hardware.nix, optional home.nix (host-only packages)
modules/
  shared/            used by NixOS, nix-darwin *and* home-manager (stylix)
  nixos/             every NixOS machine: nix, boot, locale, audio, desktop...
  darwin/            every Mac: system defaults, Homebrew, fonts
home/
  default.nix        every machine: identity, nh, stylix targets
  linux.nix          + desktop/ (niri, waybar, vicinae, mako, awww, apps)
  darwin.nix
  shell/ terminals/ dev/ neovim/
```

Every module receives `user`, `hostName` and `inputs` as arguments.

## Daily use

```sh
nh os switch          # NixOS system      (nh darwin switch on the Mac)
nh home switch        # home-manager
nix flake update      # bump every input to the latest revision, then switch
nix fmt               # format
nix flake check       # formatting, statix, deadnix, and every host evaluates
nix develop           # nixd, nixfmt, statix, deadnix, nix-diff, nvd
```

`flake.lock` is committed so every machine builds the same versions;
`nix flake update` moves them all forward together.

## Adding a machine

1. Add it to `hosts` in `flake.nix`.
2. Create `hosts/<name>/default.nix` with its `system.stateVersion`.
3. NixOS: run `install.sh` from the live ISO; it writes
   `hosts/<name>/hardware.nix`. macOS: run `install-mac.sh`.

`hosts/vetala/hardware.nix` is a placeholder (mounts by label) until it is
regenerated on the real machine.
