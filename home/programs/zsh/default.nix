{
  device,
  pkgs,
  lib,
  config,
  ...
}:
{
  home.sessionPath = [
    "$HOME/.local/scripts"
    "$HOME/.local/bin"
    "$HOME/bin"
    "/opt/nvim-linux64/bin"
    "$HOME/google-cloud-sdk/bin"
    "/opt/lua-language-server/bin"
    "$HOME/.cargo/bin"
  ];

  programs.atuin = {
    enable = true;
    enableZshIntegration = true;
    settings = {
      style = "compact";
      show_preview = true;
      filter_mode_shell_up_key_behavior = "session";
    };
  };

  programs.carapace = {
    enable = true;
    enableZshIntegration = true;
  };

  programs.fzf = {
    enable = true;
    enableZshIntegration = true;
    historyWidget.zsh.command = "";
  };

  programs.starship = {
    enable = true;
    enableZshIntegration = false;
    settings = {
      add_newline = false;
      format = "$directory$git_branch$git_status$nix_shell$character";
      right_format = "$nodejs$python$rust$golang$cmd_duration$time";

      directory = {
        style = "bold white";
        truncation_length = 3;
        truncate_to_repo = false;
      };
      git_branch = {
        style = "bold yellow";
        symbol = " ";
        format = "[$symbol$branch]($style)";
      };
      git_status = {
        style = "bold yellow";
        ahead = "⇡";
        behind = "⇣";
        diverged = "⇕";
        stashed = "";
        modified = "*";
        staged = "+";
        untracked = "?";
        format = "[$all_status$ahead_behind]($style) ";
      };
      nix_shell = {
        symbol = "󱄅";
        style = "bold white";
        format = "[$symbol ]($style)";
        impure_msg = "";
        pure_msg = "";
      };
      nodejs = {
        style = "bold #a9b665";
        symbol = "󰎙 ";
      };
      python = {
        style = "bold #d8a657";
        symbol = "󰌠 ";
      };
      rust = {
        style = "bold #e78a4e";
        symbol = "󱘗 ";
      };
      golang = {
        style = "bold #89b482";
        symbol = "󰟓 ";
      };
      cmd_duration = {
        style = "bold #d8a657";
        min_time = 1;
        format = "[$duration]($style) ";
      };
      time = {
        disabled = false;
        style = "dimmed white";
        format = "[$time]($style)";
        time_format = "%H:%M:%S";
      };
      character = {
        success_symbol = "[»](bold white)";
        error_symbol = "[»](bold red)";
        vimcmd_symbol = "[❮](bold green)";
      };
    };
  };

  programs.zsh = {
    enable = true;
    enableCompletion = true;

    autosuggestion = {
      enable = true;
      strategy = [
        "history"
        "completion"
      ];
    };
    syntaxHighlighting.enable = true;

    history = {
      size = 100000;
      save = 1000000;
      ignoreDups = true;
      ignoreSpace = true;
      share = true;
      extended = true;
    };

    sessionVariables = {
      EDITOR = "nvim";
      VISUAL = "nvim";
      LANG = "en_AU.UTF-8";
      MANPAGER = "nvim +Man!";
      FZF_DEFAULT_COMMAND = ''ag --hidden -g""'';
      NH_ROM = "1";
    };

    shellAliases = {
      v = "nvim";
      la = "ls -a";
      ldo = "lazydocker";
      aliases = "alias";
    };

    initContent = lib.mkMerge [
      (builtins.replaceStrings [ "@DEVICE@" ] [ device ] (builtins.readFile ./config.zsh))
      (lib.mkOrder 1000 ''
        if [[ $TERM != "dumb" ]]; then
          eval "$(PATH="${config.programs.starship.package}/bin:$PATH" starship init zsh)"
        fi
      '')
      (lib.mkAfter "compdef _sudo sudo")
    ];
  };
}
