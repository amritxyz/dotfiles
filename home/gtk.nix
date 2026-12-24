# settings.ini comes from the active theme (theme.nix) so switching keeps working.
{ ... }:
{
  xdg.configFile."gtk-2.0/gtkrc".text = ''
    gtk-theme-name = "Adwaita"
    gtk-icon-theme-name = "Adwaita"
  '';
  xdg.configFile."gtk-3.0/gtk.css".text = ''
    headerbar.default-decoration {
    	margin-top: -100px;
    	margin-bottom: 50px;
    }
  '';
  xdg.configFile."gtk-4.0/gtk.css".text = ''
    headerbar.default-decoration {
    	margin-top: -100px;
    	margin-bottom: 50px;
    }
  '';
}
