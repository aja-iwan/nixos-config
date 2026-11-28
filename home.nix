{ config, lib, pkgs, ... }:

{
  imports = [ ./config/config.nix ];

  home.username = "iwan";
  home.homeDirectory = "/home/iwan";
  home.stateVersion = "26.05"; 

  programs.git = {
    enable = true;
    settings = {
      init.defaultBranch = "main";
      credential.helper = "store";
      core.askpass = "";

      user = {
        name = "aja-iwan";
        email = "ajai84799@gmail.com";
      };
    };
  };

  programs.lazygit = {
    enable = true;
    settings = {
      os.editPreset = "nvim";
      refresher.refreshInterval = 2;
    };
  };

  programs.zsh = {
    enable = true;
    enableCompletion = true;
    autosuggestion.enable = true;
    syntaxHighlighting.enable = true;

    setOptions = [
      "PROMPT_SUBST"
      "AUTO_CD"
      "AUTO_PUSHD"
      "PUSHD_IGNORE_DUPS"
      "INTERACTIVE_COMMENTS"
      "HIST_IGNORE_SPACE"
      "NO_BEEP"
    ];

    shellAliases = {
      rebuild = "sudo nixos-rebuild switch --flake .#nixos";
      garbage = "sudo nix-collect-garbage -d";
      mkdir = "mkdir -pv";
      ls = "ls -a --color=auto";
      ll = "ls -lah --color=auto";
      tl = "tmux list-sessions";
      tk = "tmux kill-server";
      g = "lazygit";
      n = "nvim";
      b = "btop";
      c = "clear";
      h = "history";
      q = "exit";
    };

    initContent = ''
      precmd() {
        if ! git rev-parse --is-inside-work-tree >/dev/null 2>&1; then
          PS1_CMD1=""
          return
        fi

        local branch=$(git branch --show-current 2>/dev/null)
        [[ -z "$branch" ]] && branch=$(git rev-parse --short HEAD 2>/dev/null)

        local dirty=""
        if [[ -n $(git status --porcelain 2>/dev/null) ]]; then
          dirty="*"
        fi

        PS1_CMD1="%F{red}''${dirty}%f%F{yellow}''${branch}%f"
      }

      PS1='╭─%F{green}%n@%m%f %U%F{blue}%~%f%u %B''${PS1_CMD1}%b
      ╰─%(!.#.$) '

      function y() {
        local tmp cwd; tmp="$(mktemp -t "yazi-cwd.XXXXXX")"
        command yazi "$@" --cwd-file="$tmp"
        IFS= read -r -d $'\0' cwd < "$tmp"
        [ "$cwd" != "$PWD" ] && [ -d "$cwd" ] && builtin cd -- "$cwd" || builtin true
        command rm -f -- "$tmp"
      }

      if [ -z "$TMUX" ] && [ -n "$PS1" ]; then
        exec tmux
      fi
    '';
  };
}
