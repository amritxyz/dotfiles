# generated from the Arch dotfiles; edit this file, then rebuild
{ pkgs, ... }:
{
  xdg.configFile."mako/config".text = ''
    include=~/.config/mako/color

    font=monospace 11
    border-size=2
    border-radius=0
    icons=0
    text-alignment=left
    default-timeout=5000
    padding=8
    margin=5,15,5
    height=400

    [category=appointments]
    height=400
    width=400

    [category=calendar]
    height=400
    width=250
  '';
}
