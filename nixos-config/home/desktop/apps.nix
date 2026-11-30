# GUI applications for the Linux desktop. Host-specific additions (ROCm,
# x86_64-only apps) live in ../../hosts/<name>/home.nix.
{
  lib,
  pkgs,
  user,
  ...
}:
{
  home.packages = with pkgs; [
    # Essentials
    firefox
    bitwarden-desktop
    qbittorrent
    bottom

    # Art
    blender
    gimp
    krita

    # Editors
    antigravity-ide
    vscode

    # Files
    kdePackages.dolphin
    kdePackages.dolphin-plugins
    kdePackages.filelight

    # pi coding agent. `pi install` runs npm, which cannot write to the
    # read-only store, so give it a user-writable prefix and a node.
    (symlinkJoin {
      name = "pi-coding-agent";
      buildInputs = [ makeWrapper ];
      paths = [ pi-coding-agent ];
      postBuild = ''
        wrapProgram $out/bin/pi \
          --set NPM_CONFIG_PREFIX ${user.home}/.pi/npm/ \
          --prefix PATH : ${lib.makeBinPath [ nodejs_latest ]}
      '';
    })
  ];
}
