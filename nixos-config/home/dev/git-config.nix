{
  config,
  pkgs,
  user,
  ...
}:
let
  delta = "${config.programs.delta.package}/bin/delta";
in
{
  programs.git = {
    enable = true;
    lfs.enable = true;

    signing = {
      key = user.signingKey;
      signByDefault = true;
    };

    settings = {
      user = {
        name = user.fullName;
        inherit (user) email;
      };

      alias = {
        st = "status -sb";
        history = "log --oneline --graph --decorate --all";
        last = "log -1 HEAD --stat";
        cm = "commit -m";
        c = "commit";
        rv = "remote -v";
        chm = "checkout main";
        chu = "checkout updates";
        chun = "checkout -b updates";
        lb = "branch -a";
        bd = "branch --delete";
        forgot = "!git add . && git commit --amend --no-edit";
      };

      core = {
        editor = "nvim";
        # programs.delta only covers diff/log/show/blame; page everything else
        # (reflog, grep, branch, ...) through delta too.
        pager = delta;
      };
      pager.reflog = delta;

      ui = {
        color = "auto";
      };
      color = {
        ui = true;
      };

      merge = {
        # nvimdiff is git's built-in name for "nvim -d"
        tool = "nvimdiff";
        conflictstyle = "zdiff3";
      };

      init = {
        defaultBranch = "main";
      };
      pull = {
        ff = "only";
      };
      push = {
        autoSetupRemote = true;
      };
      fetch = {
        prune = true;
      };
      rebase = {
        autoStash = true;
      };
      diff = {
        colorMoved = "default";
      };
      gpg = {
        program = "${pkgs.gnupg}/bin/gpg";
      };
    };
  };

  # delta as the pager for diff/log/show and `git add -p`. Nested attrsets
  # become named delta features (`[delta "decorations"]`).
  programs.delta = {
    enable = true;
    enableGitIntegration = true;
    options = {
      features = "line-numbers decorations";
      syntax-theme = "OneHalfDark";
      plus-style = ''syntax "#146329"'';
      minus-style = ''syntax "#3f0001"'';

      decorations = {
        commit-decoration-style = "bold yellow box ul";
        file-style = "bold yellow";
        file-decoration-style = "box";
        hunk-header-decoration-style = "cyan ul";
        hunk-header-file-style = "cyan";
        hunk-header-line-number-style = "cyan";
        hunk-header-style = "line-number syntax";
      };

      line-numbers = {
        line-numbers = true;
        line-number-minus-style = "124";
        line-numbers-plus-style = "28";
        line-numbers-zero-style = ''"#444444"'';
        line-numbers-left-format = ''"{nm:>4}┊"'';
        line-numbers-right-format = ''"{np:>4}│"'';
        line-numbers-left-style = "cyan";
        line-numbers-right-style = "cyan";
      };
    };
  };
}
