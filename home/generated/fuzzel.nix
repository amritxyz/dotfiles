# generated from the Arch dotfiles; edit this file, then rebuild
{ pkgs, ... }:
{
  xdg.configFile."fuzzel/fuzzel.ini".text = ''
    [main]
    include=~/.config/fuzzel/color.ini
    terminal=foot -a '{cmd}' -T '{cmd}' {cmd}
    namespace = fuzzel
    font = monospace:pixelsize=16
    dpi-aware = no
    cache = /dev/null
    filter-desktop = no
    icons-enabled=no
    width = 80

    [border]
    width = 2
    radius = 0
  '';
}
