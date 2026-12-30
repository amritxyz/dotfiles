{ pkgs, ... }:
{
  xdg.configFile."xdg-desktop-portal/mango-portals.conf".text = ''
    [preferred]
    default = wlr;gtk
    org.freedesktop.impl.portal.FileChooser = gtk
  '';
}
