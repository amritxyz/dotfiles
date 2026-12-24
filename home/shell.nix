{ config, pkgs, ... }:
let
  jdbc = "${pkgs.mysql_jdbc}/share/java/mysql-connector-j.jar";
  repo = "${config.home.homeDirectory}/.local/git-repos/dotfiles";
in
{
  programs.bash = {
    enable = true;
    historyFile = "${config.xdg.stateHome}/bash/history";
    historySize = 1000;
    historyFileSize = 2000;

    shellAliases = {
      "grep" = "grep --color=auto";
      "ls" = "ls -F --color=auto";
      "l" = "ls -lF --color=auto";
      "la" = "ls -AF --color=auto";
      "ll" = "ls -lAF --color=auto";
      "c" = "clear";
      "t" = "tmux";
      "ta" = "tmux a";
      "e" = "exit";
      "torrent" = "qbittorrent";
      "rr" = "cd $HOME/.config/mango && ls -AF";
      "h" = "cd $HOME/ && ls -AF";
      "cf" = "cd $HOME/.config && ls -AF";
      "wal" = "cd $HOME/.local/share/void-wall && ls -AF";
      "mu" = "cd $HOME/.local/music && ls -AF";
      "aud" = "cd $HOME/.local/audio && ls -AF";
      "dl" = "cd $HOME/.local/dl && ls -AF";
      "dox" = "cd $HOME/.local/dox && ls -AF";
      "dev" = "cd $HOME/.local/dev && ls -AF";
      "pra" = "cd $HOME/.local/practice && ls -AF";
      "vid" = "cd $HOME/.local/vids && ls -AF";
      "img" = "cd $HOME/.local/img && ls -AF";
      "sss" = "cd $HOME/.local/img/ss && ls -AF";
      "nt" = "cd $HOME/.local/dox/notes && ls -AF";
      "gitr" = "cd $HOME/.local/git-repos && ls -AF";
      "tmp" = "cd /opt/void/ && ls -AF";
      "hs" = "cd $HOME/.local/hugo-dir && ls -AF";
      "hss" = "hugo server --noHTTPCache";
      "ff" = "fastfetch";
      ".." = "cd .. && ls -AF";
      "..." = "cd ../../ && ls -AF";
      "yta" = "yt-dlp --cookies-from-browser firefox -x";
      "yta-best" = "yt-dlp --cookies-from-browser firefox -x";
      "yta-mp3" = "yt-dlp --cookies-from-browser firefox -x --audio-format mp3";
      "yta-aac" = "yt-dlp --cookies-from-browser firefox -x --audio-format aac";
      "yta-flac" = "yt-dlp --cookies-from-browser firefox -x --audio-format flac";
      "yta-m4a" = "yt-dlp --cookies-from-browser firefox -x --audio-format m4a";
      "yta-opus" = "yt-dlp --cookies-from-browser firefox -x --audio-format opus";
      "ytv" = "yt-dlp --cookies-from-browser firefox";
      "ytv-best" = "yt-dlp --cookies-from-browser firefox -f \"bestvideo[ext=mp4]+bestaudio[ext=m4a]/bestvideo+bestaudio\" --merge-output-format mp4";
      "ytv-mp4" = "yt-dlp --cookies-from-browser firefox --merge-output-format mp4";
      "v" = "nvim";
      "vi" = "nvim";
      "vim" = "nvim";
      "mkdir" = "mkdir -p";
      "zzz" = "systemctl suspend";
      "jx" = "_JAVA_AWT_WM_NONREPARENTING=1 java";
      "cam" = "mpv --untimed --no-cache --no-osc --no-input-default-bindings --profile=low-latency --input-conf=/dev/null --title=webcam $(ls /dev/video[0,2,4,6,8] | tail -n 1)";
      "mirror" = "wl-present mirror eDP-1";
      "g" = "git";
      "gst" = "git status";
      "gc" = "git commit -m";
      "ga" = "git add";
      "gpl" = "git pull";
      "gpom" = "git push origin master";
      "gpu" = "git push";
      "gpuom" = "git push origin main";
      "gd" = "git diff";
      "gch" = "git checkout";
      "gnb" = "git checkout -b";
      "gac" = "git add . && git commit -m";
      "gca" = "git commit -a --amend";
      "grs" = "git restore --staged .";
      "gre" = "git restore";
      "gr" = "git remote";
      "gcl" = "git clone";
      "gt" = "git ls-tree -r main --name-only";
      "gb" = "git branch";
      "gf" = "git fetch";
      "glg" = "git log --graph --abbrev-commit --decorate --format=format:\"%C(bold green)%h%C(reset) - %C(bold cyan)%aD%C(reset) %C(bold yellow)(%ar)%C(reset)%C(auto)%d%C(reset)%n%  C(white)%s%C(reset) %C(dim white)- %an%C(reset)\" --all";
      jsql = "java -cp .:${jdbc}";
      jsqlc = "javac -cp .:${jdbc}";
      pc = "sudo nix-collect-garbage -d";
      nrs = "sudo nixos-rebuild switch --flake ${repo}";
    };

    initExtra = ''
    export VIRTUAL_ENV_DISABLE_PROMPT=1

    __prompt() {
        local e=$? d=$PWD h j='\j'
        __b= __v=''${VIRTUAL_ENV##*/} j=''${j@P}
        while [[ $d ]]; do
            if [[ -e $d/.git ]]; then
                h=$d/.git
                [[ -f $h ]] && { read -r h <"$h"; h=''${h#gitdir: }; [[ $h == /* ]] || h=$d/$h; }
                [[ -r $h/HEAD ]] && read -r h <"$h/HEAD"
                [[ $h == 'ref: refs/heads/'* ]] && __b=''${h#ref: refs/heads/}
                break
            fi
            d=''${d%/*}
        done
        PS1='\n\[\e[94m\]\w'
        [[ $__b ]] && PS1+=' \[\e[92m\]($__b)'
        ((e)) && PS1+=" \[\e[91m\][$e]"
        [[ $__v ]] && PS1+=' \[\e[96m\]($__v)'
        ((j)) && PS1+=" \[\e[93m\]&$j"
        PS1+='\n\[\e[90m\]\$\[\e[0m\] '
    }
    PROMPT_COMMAND=__prompt

    # LS_COLORS configuration
    export LS_COLORS='di=38;5;240:fi=38;5;248:ln=38;5;109:ex=38;5;113:'
    eval "$(dircolors -b)"

    # Fzf
    if [ -f "$HOME/.config/fzf/color" ]; then
        export FZF_DEFAULT_OPTS="$(cat ~/.config/fzf/color)"
    fi

    # Shell options and settings
    shopt -s autocd
    stty -ixon -ixoff
    export BAT_THEME="gruvbox-dark"

    # Aliases
    export PATH="$PATH:$HOME/.local/share/npm/bin/"
    # alias lf='~/.local/bin/lfub'

    man() {
        LESS_TERMCAP_mb=$'\e[1;32m' \
        LESS_TERMCAP_md=$'\e[1;32m' \
        LESS_TERMCAP_me=$'\e[0m' \
        LESS_TERMCAP_se=$'\e[0m' \
        LESS_TERMCAP_so=$'\e[30;43m' \
        LESS_TERMCAP_ue=$'\e[0m' \
        LESS_TERMCAP_us=$'\e[1;4;31m' \
        GROFF_NO_SGR=1 \
        command man "$@"
    }

    psql() {
        [ -d "$XDG_CONFIG_HOME/pg" ] || { mkdir -p "$XDG_CONFIG_HOME/pg" && chmod 700 "$XDG_CONFIG_HOME/pg"; }
        command psql "$@"
    }

    # Apply only this user's Home Manager config, without sudo.
    # shortcut: boot re-applies the last nrs, and packages are not installed; run nrs to keep changes
    hms() {
        local out
        out=$(nix build --no-link --print-out-paths \
            "${repo}#nixosConfigurations.$HOSTNAME.config.home-manager.users.$USER.home.activationPackage") || return
        HOME_MANAGER_BACKUP_EXT=backup HOME_MANAGER_BACKUP_OVERWRITE=1 "$out/activate" --driver-version 1
    }
  '';

    profileExtra = ''


    # Default programs
    export EDITOR="nvim"
    export TERMINAL="foot"
    export BROWSER="firefox"

    # Environment variables
    export XDG_CONFIG_HOME="$HOME/.config"
    export XDG_CACHE_HOME="$HOME/.cache"
    export XDG_DATA_HOME="$HOME/.local/share"
    export XDG_STATE_HOME="$HOME/.local/state"
    export XDG_RUNTIME_DIR="/run/user/$(id -u)"
    export HISTFILE="$XDG_STATE_HOME/bash/history"
    export INPUTRC="$XDG_CONFIG_HOME/shell/inputrc"
    export BASH_COMPLETION_USER_FILE="$XDG_CONFIG_HOME/bash-completion/bash_completion"
    export BUN_INSTALL="$XDG_DATA_HOME"/bun
    export WGETRC="$XDG_CONFIG_HOME/wget/wgetrc"
    export CARGO_HOME="$XDG_DATA_HOME/cargo"
    export DBUS_SESSION_BUS_ADDRESS="unix:path=$XDG_RUNTIME_DIR/bus"
    export RUSTUP_HOME="$XDG_DATA_HOME"/rustup
    export GOPATH="$XDG_DATA_HOME/go"
    export GOMODCACHE="$XDG_CACHE_HOME/go/mod"
    export GTK2_RC_FILES="$XDG_CONFIG_HOME/gtk-2.0/gtkrc":"$XDG_CONFIG_HOME/gtk-2.0/gtkrc.mine"
    export GNUPGHOME="$XDG_CONFIG_HOME/gnupg"
    export PASSWORD_STORE_DIR="$XDG_DATA_HOME"/pass
    export PHP_HISTFILE="$XDG_STATE_HOME/php/history"
    export PSQLRC="$XDG_CONFIG_HOME/pg/psqlrc"
    export PSQL_HISTORY="$XDG_STATE_HOME/psql_history"
    export PGPASSFILE="$XDG_CONFIG_HOME/pg/pgpass"
    export PGSERVICEFILE="$XDG_CONFIG_HOME/pg/pg_service.conf"
    export REDISCLI_HISTFILE="$XDG_DATA_HOME/redis/rediscli_history"
    export REDISCLI_RCFILE="$XDG_CONFIG_HOME/redis/redisclirc"
    export SSH_DIR="$XDG_CONFIG_HOME/ssh"
    export SSH_AUTH_SOCK="$(gpgconf --list-dirs agent-ssh-socket)"
    export GPG_TTY="$(tty 2>/dev/null)"
    export PYTHONSTARTUP="$HOME/.config/python/pythonrc"
    export PYTHON_HISTORY="$XDG_STATE_HOME/python_history"
    export PYTHONPYCACHEPREFIX="$XDG_CACHE_HOME/python"
    export PYTHONUSERBASE="$XDG_DATA_HOME/python"
    export PYENV_ROOT="$XDG_DATA_HOME/pyenv"
    export NODE_REPL_HISTORY="$XDG_DATA_HOME/node_repl_history"
    export NPM_CONFIG_USERCONFIG="$XDG_CONFIG_HOME/npm/npmrc"
    export NPM_CONFIG_CACHE="$XDG_CACHE_HOME/npm"
    export JDK_JAVA_OPTIONS="-Djava.util.prefs.userRoot='$XDG_CONFIG_HOME/java' -Dsun.java2d.opengl=true \
        -Dawt.useSystemAAFontSettings=on -Dswing.defaultlaf=com.sun.java.swing.plaf.gtk.GTKLookAndFeel \
        -Dswing.aatext=true"
    export DOCKER_CONFIG="$XDG_CONFIG_HOME/docker"
    export MACHINE_STORAGE_PATH="$XDG_DATA_HOME/docker-machine"
    export OLLAMA_MODELS="$XDG_DATA_HOME/ollama/models"
    export TEXMFHOME="$XDG_DATA_HOME/texmf"
    export TEXMFVAR="$XDG_CACHE_HOME/texlive/texmf-var"
    export TEXMFCONFIG="$XDG_CONFIG_HOME/texlive/texmf-config"
    export SQLITE_HISTORY="$XDG_DATA_HOME/sqlite_history"

    # Android tools
    export ANDROID_HOME="$XDG_DATA_HOME/android/sdk"
    export ANDROID_USER_HOME="$XDG_DATA_HOME/android"

    # For work
    export CLAUDE_CONFIG_DIR="$XDG_CONFIG_HOME/claude"
    export GEMINI_CLI_HOME="$XDG_CONFIG_HOME/gemini"

    # Sync GTK_THEME with current mode before session start
    THEME_MODE=$(cat ~/.config/mango/mode 2>/dev/null || cat ~/.local/share/darkman/mode 2>/dev/null || echo "light")
    export GTK_THEME="Adwaita:$THEME_MODE"

    # Paths
    export PATH="$PATH:$HOME/.local/bin"
    export PATH="$PATH:$HOME/.local/bin/statusbar"
    export PATH="$GOPATH/bin:$PATH"
    export PATH="$ANDROID_HOME/cmdline-tools/latest/bin:$ANDROID_HOME/platform-tools:$PATH"

    # start the compositor on the first console
    [[ -z $WAYLAND_DISPLAY && "$(tty)" == /dev/tty1 ]] && exec mango >/dev/null 2>&1
  '';
  };
}
