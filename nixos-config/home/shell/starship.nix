# Starship prompt (fish).
#
#   ╭─ 󱄅  ~/D/G/config_files/nixos-config    main  2  1 +12 -3        1.89  󱦟 3s 󰥔 14:32
#   ╰─❯
#
# Left: where you are (os, ssh host, directory with the repo root
# highlighted, version control). Right: what you are using (toolchains, nix
# shell, direnv) and how the last command went (exit status, duration, time).
#
# Previous prompts collapse to `❯ cmd` with the time they ran on the right
# (transient prompt), so scrollback stays readable.
#
# Colours are names from stylix's `base16` palette (the stylix starship
# target writes it), so the prompt follows the system theme. Language icons
# keep their brand colours.
#
# The `claude` profile renders the Claude Code status line:
#   starship statusline claude-code --profile claude
{ config, lib, ... }:
let
  starship = "${config.programs.starship.package}/bin/starship";

  # Rounded bubble: background colour, foreground colour, contents.
  pill =
    bg: fg: text:
    "[](fg:${bg})[${text}](bg:${bg} fg:${fg})[](fg:${bg})";
  surface = "base01";

  # Toolchain modules share one look: brand-coloured icon and version.
  lang = symbol: color: {
    inherit symbol;
    style = "bold ${color}";
    format = "[$symbol($version)]($style) ";
  };
in
{
  programs.starship = {
    enable = true;
    enableFishIntegration = true;
    enableTransience = true;

    settings = {
      add_newline = true;
      scan_timeout = 10;
      command_timeout = 500;

      format = lib.concatStrings [
        "[╭─](base03)"
        "$os"
        "$username"
        "$hostname"
        "$directory"
        "$vcs"
        "$fill"
        "$python"
        "$nodejs"
        "$bun"
        "$rust"
        "$golang"
        "$java"
        "$swift"
        "$lua"
        "$zig"
        "$php"
        "$nix_shell"
        "$direnv"
        "$docker_context"
        "$package"
        "$jobs"
        "$sudo"
        "$status"
        "$cmd_duration"
        "$battery"
        "$time"
        "$line_break"
        "[╰─](base03)"
        "$character"
      ];

      continuation_prompt = "[∙](base03) ";

      # Claude Code status line (see the header).
      profiles.claude = lib.concatStrings [
        "$directory"
        "$git_branch"
        "$git_status"
        "$claude_model"
        "$claude_context"
        "$claude_cost"
      ];

      # ── Where ─────────────────────────────────────────────────────────────

      os = {
        disabled = false;
        format = "${pill "blue" "base00" "$symbol"} ";
        symbols = {
          NixOS = " ";
          Macos = " ";
          Linux = " ";
        };
      };

      # Only shown as root or over SSH.
      username = {
        style_user = "bold yellow";
        style_root = "bold red";
        format = "[$user]($style)[@](base03)";
      };

      hostname = {
        ssh_only = true;
        ssh_symbol = "󰣀 ";
        style = "bold purple";
        format = "[$ssh_symbol$hostname]($style) ";
      };

      directory = {
        truncation_length = 5;
        # Inside a repo the path starts at the repo root.
        truncate_to_repo = true;
        truncation_symbol = "…/";
        fish_style_pwd_dir_length = 1;
        read_only = " 󰌾";
        # Setting repo_root_style is what makes starship use repo_root_format.
        # Variable styles replace the group style, so they carry the bubble
        # background too.
        before_repo_root_style = "bg:${surface} fg:base04";
        repo_root_style = "bg:${surface} fg:blue bold";
        format = "${pill surface "base05" " $path$read_only "} ";
        # Inside a repository: highlight the repo root.
        repo_root_format = lib.concatStrings [
          "[](fg:${surface})"
          "[ ](bg:${surface})"
          "[$before_root_path]($before_repo_root_style)"
          "[$repo_root]($repo_root_style)"
          "[$path$read_only ](bg:${surface} fg:base05)"
          "[](fg:${surface}) "
        ];
      };

      # ── Version control ───────────────────────────────────────────────────

      # One entry point for git and jj (and hg/pijul/fossil).
      vcs.git_modules = "$git_branch$git_commit$git_state$git_status$git_metrics";

      git_branch = {
        symbol = " ";
        truncation_length = 32;
        truncation_symbol = "…";
        format = "${pill surface "purple" "$symbol$branch"} ";
      };

      # Detached HEAD: show the commit and any tag.
      git_commit = {
        only_detached = true;
        tag_disabled = false;
        tag_symbol = "  ";
        style = "bold green";
        format = "[󰜘 $hash$tag]($style) ";
      };

      git_state = {
        style = "bold yellow";
        format = "[$state( $progress_current/$progress_total)]($style) ";
      };

      git_status = {
        style = "base05";
        format = "([$all_status$ahead_behind]($style))";
        conflicted = "[󰞇 $count](bold red) ";
        ahead = "[⇡$count](bold green) ";
        behind = "[⇣$count](bold red) ";
        diverged = "[⇡$ahead_count⇣$behind_count](bold orange) ";
        up_to_date = "";
        untracked = "[ $count](bold blue) ";
        stashed = "[󰏗 $count](bold cyan) ";
        modified = "[ $count](bold yellow) ";
        staged = "[ $count](bold green) ";
        renamed = "[󰁕 $count](bold purple) ";
        deleted = "[ $count](bold red) ";
        typechanged = "";
      };

      git_metrics = {
        disabled = false;
        added_style = "green";
        deleted_style = "red";
        format = "([+$added]($added_style) )([-$deleted]($deleted_style) )";
      };

      fill.symbol = " ";

      # ── What ──────────────────────────────────────────────────────────────

      python = (lang " " "#FFD43B") // {
        format = "[$symbol$pyenv_prefix($version)( \\($virtualenv\\))]($style) ";
      };
      nodejs = lang " " "#5FA04E";
      bun = lang " " "#FBF0DF";
      rust = lang "󱘗 " "#CE412B";
      golang = lang " " "#00ADD8";
      java = lang " " "#F89820";
      swift = lang " " "#F05138";
      lua = lang " " "#51A0CF";
      zig = lang " " "#F7A41D";
      php = lang " " "#777BB4";

      nix_shell = {
        symbol = " ";
        # Also detect `nix shell`, which sets no environment variable.
        heuristic = true;
        style = "bold #7EBAE4";
        impure_msg = "";
        pure_msg = "pure ";
        unknown_msg = "";
        format = "[$symbol$state( $name)]($style) ";
      };

      # Icon only once the .envrc is allowed; says why when it is not.
      direnv = {
        disabled = false;
        symbol = "󱁿 ";
        style = "bold orange";
        allowed_msg = "";
        not_allowed_msg = "allow?";
        denied_msg = "denied";
        format = "[$symbol$allowed]($style) ";
      };

      docker_context = {
        symbol = " ";
        style = "bold blue";
        format = "[$symbol$context]($style) ";
      };

      package = {
        symbol = "󰏗 ";
        style = "base04";
        format = "[$symbol$version]($style) ";
      };

      # ── How it went ───────────────────────────────────────────────────────

      jobs = {
        symbol = "󰜎 ";
        number_threshold = 1;
        symbol_threshold = 1;
        style = "bold cyan";
        format = "[$symbol$number]($style) ";
      };

      # Cached sudo credentials: the next sudo will not ask for a password.
      sudo = {
        disabled = false;
        symbol = " ";
        style = "bold red";
        format = "[$symbol]($style)";
      };

      status = {
        disabled = false;
        pipestatus = true;
        map_symbol = true;
        symbol = "✘ ";
        not_found_symbol = "󰍉 ";
        not_executable_symbol = " ";
        sigint_symbol = "󰟾 ";
        signal_symbol = "󱐋 ";
        style = "bold red";
        # The symbol already says what kind of failure it was.
        format = "[$symbol$status]($style) ";
        pipestatus_separator = "[│](base03)";
        pipestatus_segment_format = "[$status]($style)";
        pipestatus_format = "$pipestatus [→](base03) [$symbol$status]($style) ";
      };

      cmd_duration = {
        min_time = 2000;
        style = "bold yellow";
        format = "[󱦟 $duration]($style) ";
      };

      # Laptops only, and only when it matters.
      battery = {
        format = "[$symbol$percentage]($style) ";
        display = [
          {
            threshold = 20;
            style = "bold red";
          }
        ];
      };

      time = {
        disabled = false;
        time_format = "%R";
        style = "base04";
        format = "[󰥔 $time]($style)";
      };

      character = {
        success_symbol = "[❯](bold green)";
        error_symbol = "[❯](bold red)";
        vimcmd_symbol = "[❮](bold green)";
        vimcmd_visual_symbol = "[❮](bold yellow)";
        vimcmd_replace_symbol = "[❮](bold purple)";
        vimcmd_replace_one_symbol = "[❮](bold purple)";
      };

      # ── Claude Code status line ───────────────────────────────────────────

      claude_model = {
        symbol = "󰚩 ";
        style = "bold purple";
        format = "[$symbol$model]($style) ";
      };

      claude_context = {
        gauge_width = 10;
        format = "[$gauge $percentage]($style) ";
        display = [
          {
            threshold = 0.0;
            style = "bold green";
          }
          {
            threshold = 50.0;
            style = "bold yellow";
          }
          {
            threshold = 80.0;
            style = "bold red";
          }
        ];
      };

      claude_cost = {
        symbol = "";
        format = "[$symbol(\\$$cost)]($style) ";
        display = [
          {
            threshold = 0.0;
            style = "bold green";
          }
          {
            threshold = 2.0;
            style = "bold yellow";
          }
          {
            threshold = 10.0;
            style = "bold red";
          }
        ];
      };
    };
  };

  # Transient prompt: keep the time each past command ran on the right.
  programs.fish.functions.starship_transient_rprompt_func = "${starship} module time";
}
