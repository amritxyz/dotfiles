# generated from the Arch dotfiles; edit this file, then rebuild
{ pkgs, ... }:
{
  xdg.configFile."python/pythonrc".text = ''
    import readline
    readline.write_history_file = lambda *args: None
  '';
  xdg.configFile."npm/npmrc".text = ''
    prefix=''${XDG_DATA_HOME}/npm
    cache=''${XDG_CACHE_HOME}/npm
    init-module=''${XDG_CONFIG_HOME}/npm/config/npm-init.js
    logs-dir=''${XDG_STATE_HOME}/npm/logs
  '';
  xdg.configFile."wget/wgetrc".text = ''
    hsts-file=~/.cache/wget-hsts
  '';
  xdg.configFile."pulse/daemon.conf".text = ''
    exit-idle-time = -1
  '';
  xdg.configFile."shell/inputrc".text = ''
    $include /etc/inputrc
    set editing-mode vi
    $if mode=vi

    set show-mode-in-prompt on
    set vi-ins-mode-string \1\e[6 q\2
    set vi-cmd-mode-string \1\e[2 q\2

    set keymap vi-command
    # these are for vi-command mode
    Control-l: clear-screen
    Control-a: beginning-of-line
    Control-e: end-of-line

    set keymap vi-insert
    # these are for vi-insert mode
    Control-l: clear-screen
    Control-a: beginning-of-line
    Control-e: end-of-line

    $endif

    set colored-stats On
    set colored-completion-prefix On

    # Completion
    set show-all-if-ambiguous on
    set completion-ignore-case on
    set completion-display-width 0
    set completion-query-items 1000

    # ^C
    set echo-control-characters off

    # Command search
    "\e[A": history-search-backward
    "\e[B": history-search-forward

    # Move forward/backward by word
    "\e[1;5D": backward-word
    "\e[1;5C": forward-word
  '';
}
