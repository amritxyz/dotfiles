# generated from the Arch dotfiles; edit this file, then rebuild
{ pkgs, ... }:
{
  xdg.dataFile."darkman/themes/dark/bg-hex".text = ''
    1d2021
  '';
  xdg.dataFile."darkman/themes/dark/btop.theme".text = ''
    theme[main_bg]="#1d2021"
    theme[main_fg]="#d4be98"
    theme[title]="#ddc7a1"
    theme[hi_fg]="#ea6962"
    theme[selected_bg]="#3c3836"
    theme[selected_fg]="#ddc7a1"
    theme[inactive_fg]="#a89984"
    theme[graph_text]="#a89984"
    theme[proc_misc]="#a9b665"

    theme[cpu_box]="#504945"
    theme[mem_box]="#504945"
    theme[net_box]="#504945"
    theme[proc_box]="#504945"
    theme[div_line]="#504945"

    theme[temp_start]="#a9b665"
    theme[temp_mid]="#d8a657"
    theme[temp_end]="#ea6962"

    theme[cpu_start]="#a9b665"
    theme[cpu_mid]="#d8a657"
    theme[cpu_end]="#ea6962"

    theme[free_start]="#a9b665"
    theme[free_mid]=""
    theme[free_end]=""

    theme[cached_start]="#89b482"
    theme[cached_mid]=""
    theme[cached_end]=""

    theme[available_start]="#7daea3"
    theme[available_mid]=""
    theme[available_end]=""

    theme[used_start]="#ea6962"
    theme[used_mid]=""
    theme[used_end]=""

    theme[download_start]="#d8a657"
    theme[download_mid]=""
    theme[download_end]=""

    theme[upload_start]="#d3869b"
    theme[upload_mid]=""
    theme[upload_end]=""

  '';
  xdg.dataFile."darkman/themes/dark/cmus".text = ''
    set color_win_fg=default
    set color_win_bg=default

    set color_cmdline_bg=default
    set color_cmdline_fg=180
    set color_error=167
    set color_info=179
    set color_separator=59

    set color_statusline_bg=235
    set color_statusline_fg=180
    set color_statusline_progress_bg=237
    set color_statusline_progress_fg=108

    set color_titleline_bg=235
    set color_titleline_fg=108

    set color_win_title_bg=235
    set color_win_title_fg=108

    set color_win_cur=108

    set color_win_cur_sel_bg=237
    set color_win_cur_sel_fg=108

    set color_win_inactive_cur_sel_bg=default
    set color_win_inactive_cur_sel_fg=244

    set color_win_sel_bg=237
    set color_win_sel_fg=180

    set color_win_inactive_sel_bg=default
    set color_win_inactive_sel_fg=244

    set color_win_dir=108
  '';
  xdg.dataFile."darkman/themes/dark/fuzzel.ini".text = ''
    [colors]
    background=1d2021cc
    text=d4be98ff
    placeholder=928374ff
    input=d4be98ff
    match=d8a657ff
    selection=3c3836ff
    selection-text=ddc7a1ff
    selection-match=7daea3ff
    counter=a89984ff
    border=d8a657ff
  '';
  xdg.dataFile."darkman/themes/dark/fzf".text = ''
    --color=dark --color=fg:#a89984,bg:#1d2021,hl:#7daea3 --color=fg+:#d4be98,bg+:#32302f,hl+:#7daea3 --color=info:#d8a657,prompt:#d8a657,pointer:#89b482 --color=marker:#ea6962,spinner:#89b482,header:#7daea3
  '';
  xdg.dataFile."darkman/themes/dark/gtk.ini".text = ''
    [Settings]
    gtk-theme-name=Adwaita:dark
    gtk-icon-theme-name=Adwaita
    gtk-application-prefer-dark-theme=true
  '';
  xdg.dataFile."darkman/themes/dark/imv".text = ''
    [options]
    background = #1d2021
    overlay = false
    overlay_font = monospace:14

    [binds]
    <Ctrl+p> = prev
    <Ctrl+n> = next
    <Shift+K> = zoom +1
    <Shift+J> = zoom -1
    <Escape> = quit
    <R> = reset
    <m> = flip horizontal
    <Shift+M> = flip vertical
    <y> = exec wl-copy < "$imv_current_file"
  '';
  xdg.dataFile."darkman/themes/dark/mako".text = ''
    background-color=#282828
    text-color=#d4be98
    border-color=#504945

    [urgency=low]
    background-color=#1d2021
    text-color=#a89984
    border-color=#3c3836
    default-timeout=3000

    [urgency=normal]
    background-color=#282828
    text-color=#d4be98
    border-color=#7daea3
    default-timeout=5000

    [urgency=critical]
    background-color=#3c1f1e
    text-color=#ddc7a1
    border-color=#ea6962
    default-timeout=8000
  '';
  xdg.dataFile."darkman/themes/dark/mango.conf".text = ''
    # MangoWM Theme - Dark (Gruvbox)
    root_color=0x1d2021ff
    border_color=0x504945ff
    focus_color=0xd8a657ff
    drop_color=0xa9b66555
    split_color=0xe78a4eff
    maximized_screen_color=0x89b482ff
    urgent_color=0xea6962ff
    scratchpad_color=0x7daea3ff
    global_color=0xd3869bff
    overlay_color=0x89b482ff

    dim_enable=1
    dim_focused_color=0x00000000
    dim_unfocused_color=0x00000033

    env=GTK_THEME,Adwaita:dark
  '';
  xdg.dataFile."darkman/themes/dark/qt5ct.conf".text = ''
    [ColorScheme]
    active_colors=#d4be98, #32302f, #504945, #3c3836, #1d2021, #282828, #d4be98, #ddc7a1, #d4be98, #282828, #1d2021, #1d2021, #7daea3, #1d2021, #7daea3, #d3869b, #32302f, #32302f, #d4be98, #928374
    disabled_colors=#d4be98, #32302f, #504945, #3c3836, #1d2021, #282828, #d4be98, #ddc7a1, #d4be98, #282828, #1d2021, #1d2021, #7daea3, #1d2021, #7daea3, #d3869b, #32302f, #32302f, #d4be98, #928374
    inactive_colors=#d4be98, #32302f, #504945, #3c3836, #1d2021, #282828, #d4be98, #ddc7a1, #d4be98, #282828, #1d2021, #1d2021, #7daea3, #1d2021, #7daea3, #d3869b, #32302f, #32302f, #d4be98, #928374
  '';
  xdg.dataFile."darkman/themes/dark/qt6ct.conf".text = ''
    [ColorScheme]
    active_colors=#d4be98,#32302f,#504945,#3c3836,#1d2021,#282828,#d4be98,#ddc7a1,#d4be98,#282828,#1d2021,#1d2021,#7daea3,#1d2021,#7daea3,#d3869b,#32302f,#32302f,#d4be98,#928374,#7daea3
    disabled_colors=#d4be98,#32302f,#504945,#3c3836,#1d2021,#282828,#d4be98,#ddc7a1,#d4be98,#282828,#1d2021,#1d2021,#7daea3,#1d2021,#7daea3,#d3869b,#32302f,#32302f,#d4be98,#928374,#7daea3
    inactive_colors=#d4be98,#32302f,#504945,#3c3836,#1d2021,#282828,#d4be98,#ddc7a1,#d4be98,#282828,#1d2021,#1d2021,#7daea3,#1d2021,#7daea3,#d3869b,#32302f,#32302f,#d4be98,#928374,#7daea3
  '';
  xdg.dataFile."darkman/themes/dark/tmux.conf".text = ''
    set-option -g status-position "bottom"
    set-option -g status-style bg=#32302f,fg=#d4be98
    set-option -g status-left '#[bg=#32302f,fg=#d4be98,bold]#{?client_prefix,,  nyx  }#[bg=#7daea3,fg=#1d2021,bold]#{?client_prefix,  void  ,}'
    set-option -g status-right ' Session #S '
    set-option -g window-status-format ' #I #W '
    set-option -g window-status-current-format '#[bg=#7daea3,fg=#1d2021] #I #W#{?window_zoomed_flag, *Z , }'
  '';
  xdg.dataFile."darkman/themes/dark/waybar.css".text = ''
    @define-color bg-main #1d2021;
    @define-color bg-alt #32302f;
    @define-color bg-active #7daea3;

    @define-color fg-main #d4be98;
    @define-color fg-dim #a89984;

    @define-color sel-bg #7daea3;
    @define-color sel-fg #1d2021;

    @define-color border-main #504945;
    @define-color border-soft #3c3836;
    @define-color border-sel #ea6962;

    @define-color red #ea6962;
    @define-color yellow #d8a657;
    @define-color yellow-soft #e78a4e;
    @define-color green #a9b665;
    @define-color blue #7daea3;
    @define-color cyan #89b482;
    @define-color magenta #d3869b;

    @define-color accent #7daea3;
  '';
  xdg.dataFile."darkman/themes/dark/zathura".text = ''
    set notification-error-bg "#ea6962ff"
    set notification-error-fg "#ddc7a1ff"
    set notification-warning-bg "#d8a657ff"
    set notification-warning-fg "#1d2021ff"
    set notification-bg "#1d2021ff"
    set notification-fg "#d4be98ff"
    set completion-bg "#1d2021ff"
    set completion-fg "#a89984ff"
    set completion-group-bg "#1d2021ff"
    set completion-group-fg "#a89984ff"
    set completion-highlight-bg "#7daea3ff"
    set completion-highlight-fg "#1d2021ff"
    set index-bg "#1d2021ff"
    set index-fg "#d4be98ff"
    set index-active-bg "#7daea3ff"
    set index-active-fg "#1d2021ff"
    set inputbar-bg "#1d2021ff"
    set inputbar-fg "#d4be98ff"
    set statusbar-bg "#32302fff"
    set statusbar-fg "#d4be98ff"
    set highlight-color "#d8a657cc"
    set highlight-active-color "#e78a4eff"
    set default-bg "#1d2021ff"
    set default-fg "#d4be98ff"
    set render-loading true
    set render-loading-fg "#d4be98ff"
    set render-loading-bg "#1d2021ff"

    set recolor-lightcolor "#1d2021ff"
    set recolor-darkcolor "#d4be98ff"
  '';
  xdg.dataFile."darkman/themes/light/bg-hex".text = ''
    f9f5d7
  '';
  xdg.dataFile."darkman/themes/light/btop.theme".text = ''
    theme[main_bg]="#f9f5d7"
    theme[main_fg]="#654735"
    theme[title]="#4f3829"
    theme[hi_fg]="#c14a4a"
    theme[selected_bg]="#ebdbb2"
    theme[selected_fg]="#4f3829"
    theme[inactive_fg]="#7c6f64"
    theme[graph_text]="#7c6f64"
    theme[proc_misc]="#6c782e"

    theme[cpu_box]="#a89984"
    theme[mem_box]="#a89984"
    theme[net_box]="#a89984"
    theme[proc_box]="#a89984"
    theme[div_line]="#a89984"

    theme[temp_start]="#6c782e"
    theme[temp_mid]="#b47109"
    theme[temp_end]="#c14a4a"

    theme[cpu_start]="#6c782e"
    theme[cpu_mid]="#b47109"
    theme[cpu_end]="#c14a4a"

    theme[free_start]="#6c782e"
    theme[free_mid]=""
    theme[free_end]=""

    theme[cached_start]="#4c7a5d"
    theme[cached_mid]=""
    theme[cached_end]=""

    theme[available_start]="#45707a"
    theme[available_mid]=""
    theme[available_end]=""

    theme[used_start]="#c14a4a"
    theme[used_mid]=""
    theme[used_end]=""

    theme[download_start]="#b47109"
    theme[download_mid]=""
    theme[download_end]=""

    theme[upload_start]="#945e80"
    theme[upload_mid]=""
    theme[upload_end]=""

  '';
  xdg.dataFile."darkman/themes/light/cmus".text = ''
    set color_win_fg=default
    set color_win_bg=default

    set color_cmdline_bg=default
    set color_cmdline_fg=95
    set color_error=131
    set color_info=136
    set color_separator=144

    set color_statusline_bg=187
    set color_statusline_fg=95
    set color_statusline_progress_bg=187
    set color_statusline_progress_fg=66

    set color_titleline_bg=187
    set color_titleline_fg=66

    set color_win_title_bg=187
    set color_win_title_fg=66

    set color_win_cur=66

    set color_win_cur_sel_bg=187
    set color_win_cur_sel_fg=66

    set color_win_inactive_cur_sel_bg=default
    set color_win_inactive_cur_sel_fg=244

    set color_win_sel_bg=187
    set color_win_sel_fg=95

    set color_win_inactive_sel_bg=default
    set color_win_inactive_sel_fg=244

    set color_win_dir=65
  '';
  xdg.dataFile."darkman/themes/light/fuzzel.ini".text = ''
    [colors]
    background=f9f5d7cc
    text=654735ff
    placeholder=928374ff
    input=654735ff
    match=b47109ff
    selection=ebdbb2ff
    selection-text=4f3829ff
    selection-match=45707aff
    counter=7c6f64ff
    border=b47109ff
  '';
  xdg.dataFile."darkman/themes/light/fzf".text = ''
    --color=light --color=fg:#654735,bg:#f9f5d7,hl:#45707a --color=fg+:#654735,bg+:#f2e5bc,hl+:#45707a --color=info:#b47109,prompt:#b47109,pointer:#c14a4a --color=marker:#c14a4a,spinner:#4c7a5d,header:#45707a
  '';
  xdg.dataFile."darkman/themes/light/gtk.ini".text = ''
    [Settings]
    gtk-theme-name=Adwaita
    gtk-icon-theme-name=Adwaita
    gtk-application-prefer-dark-theme=false
  '';
  xdg.dataFile."darkman/themes/light/imv".text = ''
    [options]
    background = #f9f5d7
    overlay = false
    overlay_font = monospace:14

    [binds]
    <Ctrl+p> = prev
    <Ctrl+n> = next
    <Shift+K> = zoom +1
    <Shift+J> = zoom -1
    <Escape> = quit
    <R> = reset
    <m> = flip horizontal
    <Shift+M> = flip vertical
    <y> = exec wl-copy < "$imv_current_file"
  '';
  xdg.dataFile."darkman/themes/light/mako".text = ''
    background-color=#f2e5bc
    text-color=#654735
    border-color=#a89984

    [urgency=low]
    background-color=#eee0b7
    text-color=#7c6f64
    border-color=#ebdbb2
    default-timeout=3000

    [urgency=normal]
    background-color=#f2e5bc
    text-color=#654735
    border-color=#45707a
    default-timeout=5000

    [urgency=critical]
    background-color=#f2d3c0
    text-color=#c14a4a
    border-color=#c14a4a
    default-timeout=8000
  '';
  xdg.dataFile."darkman/themes/light/mango.conf".text = ''
    # MangoWM Theme - Light (Gruvbox)
    root_color=0xf9f5d7ff
    border_color=0xa89984ff
    focus_color=0xb47109ff
    drop_color=0x6c782e55
    split_color=0xc35e0aff
    maximized_screen_color=0x4c7a5dff
    urgent_color=0xc14a4aff
    scratchpad_color=0x45707aff
    global_color=0x945e80ff
    overlay_color=0x4c7a5dff

    dim_enable=1
    dim_focused_color=0x00000000
    dim_unfocused_color=0x6547351a

    env=GTK_THEME,Adwaita
  '';
  xdg.dataFile."darkman/themes/light/qt5ct.conf".text = ''
    [ColorScheme]
    active_colors=#654735, #f2e5bc, #f5edca, #eee0b7, #a89984, #ebdbb2, #654735, #4f3829, #654735, #f5edca, #f9f5d7, #a89984, #45707a, #f9f5d7, #45707a, #945e80, #f2e5bc, #f2e5bc, #654735, #7c6f64
    disabled_colors=#654735, #f2e5bc, #f5edca, #eee0b7, #a89984, #ebdbb2, #654735, #4f3829, #654735, #f5edca, #f9f5d7, #a89984, #45707a, #f9f5d7, #45707a, #945e80, #f2e5bc, #f2e5bc, #654735, #7c6f64
    inactive_colors=#654735, #f2e5bc, #f5edca, #eee0b7, #a89984, #ebdbb2, #654735, #4f3829, #654735, #f5edca, #f9f5d7, #a89984, #45707a, #f9f5d7, #45707a, #945e80, #f2e5bc, #f2e5bc, #654735, #7c6f64
  '';
  xdg.dataFile."darkman/themes/light/qt6ct.conf".text = ''
    [ColorScheme]
    active_colors=#654735,#f2e5bc,#f5edca,#eee0b7,#a89984,#ebdbb2,#654735,#4f3829,#654735,#f5edca,#f9f5d7,#a89984,#45707a,#f9f5d7,#45707a,#945e80,#f2e5bc,#f2e5bc,#654735,#7c6f64,#45707a
    disabled_colors=#654735,#f2e5bc,#f5edca,#eee0b7,#a89984,#ebdbb2,#654735,#4f3829,#654735,#f5edca,#f9f5d7,#a89984,#45707a,#f9f5d7,#45707a,#945e80,#f2e5bc,#f2e5bc,#654735,#7c6f64,#45707a
    inactive_colors=#654735,#f2e5bc,#f5edca,#eee0b7,#a89984,#ebdbb2,#654735,#4f3829,#654735,#f5edca,#f9f5d7,#a89984,#45707a,#f9f5d7,#45707a,#945e80,#f2e5bc,#f2e5bc,#654735,#7c6f64,#45707a
  '';
  xdg.dataFile."darkman/themes/light/tmux.conf".text = ''
    set-option -g status-position "bottom"
    set-option -g status-style bg=#f2e5bc,fg=#654735
    set-option -g status-left '#[bg=#f2e5bc,fg=#654735,bold]#{?client_prefix,,  nyx  }#[bg=#45707a,fg=#f9f5d7,bold]#{?client_prefix,  void  ,}'
    set-option -g status-right ' Session #S '
    set-option -g window-status-format ' #I #W '
    set-option -g window-status-current-format '#[bg=#45707a,fg=#f9f5d7] #I #W#{?window_zoomed_flag, *Z , }'
  '';
  xdg.dataFile."darkman/themes/light/waybar.css".text = ''
    @define-color bg-main #f9f5d7;
    @define-color bg-alt #f2e5bc;
    @define-color bg-active #45707a;

    @define-color fg-main #654735;
    @define-color fg-dim #7c6f64;

    @define-color sel-bg #45707a;
    @define-color sel-fg #f9f5d7;

    @define-color border-main #a89984;
    @define-color border-soft #ebdbb2;
    @define-color border-sel #c14a4a;

    @define-color red #c14a4a;
    @define-color yellow #b47109;
    @define-color yellow-soft #c35e0a;
    @define-color green #6c782e;
    @define-color blue #45707a;
    @define-color cyan #4c7a5d;
    @define-color magenta #945e80;

    @define-color accent #45707a;
  '';
  xdg.dataFile."darkman/themes/light/zathura".text = ''
    set notification-error-bg "#c14a4aff"
    set notification-error-fg "#f9f5d7ff"
    set notification-warning-bg "#b47109ff"
    set notification-warning-fg "#f9f5d7ff"
    set notification-bg "#f9f5d7ff"
    set notification-fg "#654735ff"
    set completion-bg "#f9f5d7ff"
    set completion-fg "#7c6f64ff"
    set completion-group-bg "#f9f5d7ff"
    set completion-group-fg "#7c6f64ff"
    set completion-highlight-bg "#45707aff"
    set completion-highlight-fg "#f9f5d7ff"
    set index-bg "#f9f5d7ff"
    set index-fg "#654735ff"
    set index-active-bg "#45707aff"
    set index-active-fg "#f9f5d7ff"
    set inputbar-bg "#f9f5d7ff"
    set inputbar-fg "#654735ff"
    set statusbar-bg "#f2e5bcff"
    set statusbar-fg "#654735ff"
    set highlight-color "#b47109cc"
    set highlight-active-color "#c35e0aff"
    set default-bg "#f9f5d7ff"
    set default-fg "#654735ff"
    set render-loading true
    set render-loading-fg "#654735ff"
    set render-loading-bg "#f9f5d7ff"

    set recolor-lightcolor "#f9f5d7ff"
    set recolor-darkcolor "#654735ff"
  '';
  xdg.dataFile."darkman/bin/theme-set".text = ''
    #!/bin/sh
    # ~/.local/share/theme/bin/theme-set
    #
    # set -ue

    THEME_DIR="$HOME/.local/share/darkman"
    THEME="''${1:-}"

    warn() { printf 'theme-set: WARNING: %s\n' "$*" >&2; }
    log()  { printf 'theme-set: %s\n' "$*"; }

    case "$THEME" in
    	dark|light) ;;
    	*)
    		echo "Usage: theme-set <dark|light>" >&2
    		exit 1
    		;;
    esac

    SRC="$THEME_DIR/themes/$THEME"
    [ -d "$SRC" ] || { warn "theme not found: $SRC"; exit 1; }

    mkdir -p "$THEME_DIR" 2>/dev/null || true
    printf '%s\n' "$THEME" > "$THEME_DIR/mode"

    ## Helpers

    have() {
    	command -v "$1" >/dev/null 2>&1
    }

    running() {
    	have pgrep || return 1
    	pgrep -x "$1" >/dev/null 2>&1
    }

    app_signal() {
    	sig="$1"
    	name="$2"

    	have pgrep || return 0

    	pids=$(pgrep -x "$name" 2>/dev/null) || return 0

    	for pid in $pids; do
    		kill -s "$sig" "$pid" 2>/dev/null || true
    	done

    	return 0
    }

    stop_app() {
    	name="$1"

    	have pgrep || return 0

    	pids=$(pgrep -x "$name" 2>/dev/null) || return 0
    	[ -n "$pids" ] || return 0

    	for pid in $pids; do
    		kill -s TERM "$pid" 2>/dev/null || true
    	done

    	i=0
    	while [ "$i" -lt 20 ]; do
    		if ! pgrep -x "$name" >/dev/null 2>&1; then
    			return 0
    		fi

    		# Fractional sleep; fall back if unsupported.
    		sleep 0.1 2>/dev/null || sleep 1

    		i=$((i + 1))
    	done

    	warn "$name did not stop quickly; sending KILL"

    	pids=$(pgrep -x "$name" 2>/dev/null) || return 0
    	for pid in $pids; do
    		kill -s KILL "$pid" 2>/dev/null || true
    	done

    	return 0
    }

    spawn() {
    	if have setsid; then
    		setsid "$@" >/dev/null 2>&1 < /dev/null &
    	else
    		"$@" >/dev/null 2>&1 < /dev/null &
    	fi
    }

    copy_file() {
    	src="$1"
    	dest="$2"

    	if [ ! -f "$src" ]; then
    		warn "missing theme file: $src"
    		return 0
    	fi

    	if have install; then
    		install -Dm644 "$src" "$dest" >/dev/null 2>&1 ||
    			warn "failed copy: $src -> $dest"
    	else
    		destdir=$(dirname "$dest")
    		mkdir -p "$destdir" 2>/dev/null ||
    			warn "failed mkdir: $destdir"

    		cp -f "$src" "$dest" 2>/dev/null ||
    			warn "failed copy: $src -> $dest"
    	fi

    	return 0
    }

    ## Application handlers

    apply_mango() {
    	mkdir -p "$HOME/.config/mango" 2>/dev/null || true
    	copy_file "$SRC/mango.conf" "$HOME/.config/mango/theme.conf"
    	printf '%s\n' "$THEME" > "$HOME/.config/mango/mode" || warn "failed writing mango mode"
    	return 0
    }

    apply_gtk() {
    	if have gsettings; then
    		copy_file "$SRC/gtk.ini" "$HOME/.config/gtk-3.0/settings.ini"
    		copy_file "$SRC/gtk.ini" "$HOME/.config/gtk-4.0/settings.ini"

    		if [ "$THEME" = "dark" ]; then
    			GTK_NAME="Adwaita-dark"
    		else
    			GTK_NAME="Adwaita"
    		fi

    		gsettings set org.gnome.desktop.interface color-scheme "prefer-$THEME" \
    			>/dev/null 2>&1 || warn "gsettings color-scheme failed"

    		gsettings set org.gnome.desktop.interface gtk-theme "$GTK_NAME" \
    			>/dev/null 2>&1 || warn "gsettings gtk-theme failed"
    	else
    		warn "gsettings not found"
    	fi

    	return 0
    }

    apply_foot() {
    	mkdir -p "$HOME/.config/foot" 2>/dev/null || true

    	if ! printf 'initial-color-theme=%s\n' "$THEME" > "$HOME/.config/foot/color.ini" 2>/dev/null; then
    		warn "failed writing ~/.config/foot/color.ini"
    	fi

    	# Foot must include this file from foot.conf for this to matter.
    	# Example in foot.conf:
    	# include=~/.config/foot/color.ini

    	if running foot; then
    		if [ "$THEME" = dark ]; then
    			app_signal USR1 foot
    		else
    			app_signal USR2 foot
    		fi
    	fi

    	return 0
    }

    apply_fuzzel() {
    	copy_file "$SRC/fuzzel.ini" "$HOME/.config/fuzzel/color.ini"
    	return 0
    }

    apply_mako() {
    	copy_file "$SRC/mako" "$HOME/.config/mako/color"

    	if running mako; then
    		# makoctl reload if available.
    		if have makoctl && makoctl reload >/dev/null 2>&1; then
    			return 0
    		fi

    		# fallback: safely restart mako.
    		stop_app mako
    	fi

    	if have mako; then
    		if ! running mako; then
    			spawn mako
    		fi
    	else
    		warn "mako not found"
    	fi

    	return 0
    }

    apply_waybar() {
    	copy_file "$SRC/waybar.css" "$HOME/.config/waybar/color.css"

    	# Waybar usually reloads on SIGUSR2.
    	app_signal USR2 waybar

    	return 0
    }

    apply_nvim() {
    	mkdir -p "$HOME/.config/nvim" 2>/dev/null || true

    	if ! printf '%s\n' "$THEME" > "$HOME/.config/nvim/current_state" 2>/dev/null; then
    		warn "failed writing ~/.config/nvim/current_state"
    	fi

    	# WARNING:
    	# Neovim does not safely handle SIGUSR1 by default unless your config
    	# explicitly sets that up.
    	# Require: SIGUSR1 handler
    	#
    	# app_signal USR1 nvim

    	return 0
    }

    apply_btop() {
    	copy_file "$SRC/btop.theme" "$HOME/.config/btop/themes/color.theme"

    	app_signal USR2 btop

    	return 0
    }

    apply_qt() {
    	copy_file "$SRC/qt5ct.conf" "$HOME/.config/qt5ct/color.conf"
    	copy_file "$SRC/qt6ct.conf" "$HOME/.config/qt6ct/color.conf"
    	return 0
    }

    apply_tmux() {
    	copy_file "$SRC/tmux.conf" "$HOME/.config/tmux/color.conf"

    	if have tmux && tmux info >/dev/null 2>&1; then
    		# Try full reload first. If that fails, try only color.conf.
    		if ! tmux source-file "$HOME/.config/tmux/tmux.conf" >/dev/null 2>&1; then
    			tmux source-file "$HOME/.config/tmux/color.conf" >/dev/null 2>&1 ||
    				warn "tmux reload failed"
    		fi
    	fi

    	return 0
    }

    apply_zathura() {
    	copy_file "$SRC/zathura" "$HOME/.config/zathura/color"

    	# If this closes zathura, zathura build may not handle USR2.
    	# In that case comment this line.
    	# app_signal USR2 zathura

    	return 0
    }

    apply_cmus() {
    	copy_file "$SRC/cmus" "$HOME/.config/cmus/color"

    	if have cmus-remote && cmus-remote -Q >/dev/null 2>&1; then
    		cmus-remote -C "source $HOME/.config/cmus/color" \
    			>/dev/null 2>&1 || warn "cmus-remote source failed"
    	fi

    	return 0
    }

    apply_fzf() {
    	copy_file "$SRC/fzf" "$HOME/.config/fzf/color"
    	return 0
    }

    apply_imv() {
    	copy_file "$SRC/imv" "$HOME/.config/imv/config"
    	return 0
    }

    apply_swaybg() {
    	bg_file="$SRC/bg-hex"

    	# If dont wanna use swaybg, just remove bg-hex or remove this function
    	# from the application list below.
    	if [ ! -f "$bg_file" ]; then
    		return 0
    	fi

    	if ! have swaybg; then
    		warn "swaybg not found"
    		return 0
    	fi

    	bg=$(head -n 1 "$bg_file" 2>/dev/null | tr -d '[:space:]')

    	if [ -z "$bg" ]; then
    		warn "empty bg-hex file"
    		return 0
    	fi

    	stop_app swaybg
    	spawn swaybg -c "$bg"

    	return 0
    }

    # Run all handlers
    for app in \
    	mango \
    	gtk \
    	foot \
    	fuzzel \
    	mako \
    	waybar \
    	nvim \
    	btop \
    	qt \
    	tmux \
    	zathura \
    	cmus \
    	fzf \
    	imv \
    	swaybg
    do
    	log "applying $app"

    	if ! "apply_$app"; then
    		warn "$app failed"
    	fi
    done

    # Under MangoWM: update the GTK env, restart the portal, then reload the config
    # (after all config/theme files have been written).
    if have mmsg; then
    	export GTK_THEME="Adwaita:$THEME"
    	dbus-update-activation-environment --systemd GTK_THEME

    	# INFO:
    	#   * Changing theme don't take effect on the file_picker from
    	#     XDG_DESKTOP_PORTAL_GTK without restarting them.
    	#   * Restarting portal can break recording or screen-sharing.
    	stop_app polkit-gnome-au
    	# ${pkgs.polkit_gnome}/libexec/polkit-gnome-authentication-agent-1 &
    	spawn ${pkgs.polkit_gnome}/libexec/polkit-gnome-authentication-agent-1
    	systemctl --user restart xdg-desktop-portal-gtk.service # xdg-desktop-portal-wlr.service xdg-desktop-portal.service

    	mmsg dispatch reload_config >/dev/null 2>&1 || true
    fi

    # Optional notification.
    if have notify-send; then
    	notify-send -u low "Theme Changed" "$THEME activated" \
    		>/dev/null 2>&1 || true
    fi

    exit 0
  '';
  xdg.dataFile."darkman/bin/theme-set".executable = true;
}
