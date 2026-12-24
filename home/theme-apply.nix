# Re-applies the current light/dark mode on every rebuild.
{ lib, pkgs, ... }:
{
  home.activation.applyTheme = lib.hm.dag.entryAfter [ "linkGeneration" ] ''
    data="$HOME/.local/share/darkman"
    mode=$(cat "$data/mode" 2>/dev/null || echo dark)
    src="$data/themes/$mode"
    put() { run install -Dm644 "$src/$1" "$HOME/.config/$2"; }
    put mango.conf mango/theme.conf
    put gtk.ini gtk-3.0/settings.ini
    put gtk.ini gtk-4.0/settings.ini
    put fuzzel.ini fuzzel/color.ini
    put mako mako/color
    put waybar.css waybar/color.css
    put btop.theme btop/themes/color.theme
    put qt5ct.conf qt5ct/color.conf
    put qt6ct.conf qt6ct/color.conf
    put tmux.conf tmux/color.conf
    put zathura zathura/color
    put cmus cmus/color
    put fzf fzf/color
    put imv imv/config
    run sh -c "echo $mode > '$data/mode'; echo $mode > '$HOME/.config/mango/mode'"
    run sh -c "echo initial-color-theme=$mode > '$HOME/.config/foot/color.ini'"
  '';
}
