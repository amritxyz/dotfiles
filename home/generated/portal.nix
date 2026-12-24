# generated from the Arch dotfiles; edit this file, then rebuild
{ pkgs, ... }:
{
  xdg.configFile."xdg-desktop-portal/mango-portals.conf".text = ''
    [preferred]
    default = wlr;gtk
    org.freedesktop.impl.portal.FileChooser = gtk
  '';
}
