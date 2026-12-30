# generated from the Arch dotfiles; edit this file, then rebuild
{ pkgs, ... }:
{
  xdg.dataFile."darkman/themes/dark/bg-hex".text = ''
    282828
  '';
  xdg.dataFile."darkman/themes/dark/btop.theme".text = ''
    theme[main_bg]="#282828"
    theme[main_fg]="#ebdbb2"
    theme[title]="#ebdbb2"
    theme[hi_fg]="#fb4934"
    theme[selected_bg]="#45403d"
    theme[selected_fg]="#ebdbb2"
    theme[inactive_fg]="#a89984"
    theme[graph_text]="#a89984"
    theme[proc_misc]="#b8bb26"

    theme[cpu_box]="#5a524c"
    theme[mem_box]="#5a524c"
    theme[net_box]="#5a524c"
    theme[proc_box]="#5a524c"
    theme[div_line]="#5a524c"

    theme[temp_start]="#b8bb26"
    theme[temp_mid]="#fabd2f"
    theme[temp_end]="#fb4934"

    theme[cpu_start]="#b8bb26"
    theme[cpu_mid]="#fabd2f"
    theme[cpu_end]="#fb4934"

    theme[free_start]="#b8bb26"
    theme[free_mid]=""
    theme[free_end]=""

    theme[cached_start]="#8ec07c"
    theme[cached_mid]=""
    theme[cached_end]=""

    theme[available_start]="#83a598"
    theme[available_mid]=""
    theme[available_end]=""

    theme[used_start]="#fb4934"
    theme[used_mid]=""
    theme[used_end]=""

    theme[download_start]="#fabd2f"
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
    set color_cmdline_fg=223
    set color_error=167
    set color_info=214
    set color_separator=239

    set color_statusline_bg=236
    set color_statusline_fg=223
    set color_statusline_progress_bg=237
    set color_statusline_progress_fg=108

    set color_titleline_bg=236
    set color_titleline_fg=108

    set color_win_title_bg=236
    set color_win_title_fg=108

    set color_win_cur=108

    set color_win_cur_sel_bg=237
    set color_win_cur_sel_fg=108

    set color_win_inactive_cur_sel_bg=default
    set color_win_inactive_cur_sel_fg=245

    set color_win_sel_bg=237
    set color_win_sel_fg=223

    set color_win_inactive_sel_bg=default
    set color_win_inactive_sel_fg=245

    set color_win_dir=108
  '';
  xdg.dataFile."darkman/themes/dark/fuzzel.ini".text = ''
    [colors]
    background=282828cc
    text=ebdbb2ff
    placeholder=928374ff
    input=ebdbb2ff
    match=fabd2fff
    selection=45403dff
    selection-text=ebdbb2ff
    selection-match=83a598ff
    counter=a89984ff
    border=fabd2fff
  '';
  xdg.dataFile."darkman/themes/dark/fzf".text = ''
    --color=dark --color=fg:#a89984,bg:#282828,hl:#83a598 --color=fg+:#ebdbb2,bg+:#3c3836,hl+:#83a598 --color=info:#fabd2f,prompt:#fabd2f,pointer:#8ec07c --color=marker:#fb4934,spinner:#8ec07c,header:#83a598
  '';
  xdg.dataFile."darkman/themes/dark/gtk.ini".text = ''
    [Settings]
    gtk-theme-name=Adwaita:dark
    gtk-icon-theme-name=Adwaita
    gtk-application-prefer-dark-theme=true
  '';
  xdg.dataFile."darkman/themes/dark/imv".text = ''
    [options]
    background = #282828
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
    background-color=#32302f
    text-color=#ebdbb2
    border-color=#5a524c

    [urgency=low]
    background-color=#282828
    text-color=#a89984
    border-color=#45403d
    default-timeout=3000

    [urgency=normal]
    background-color=#32302f
    text-color=#ebdbb2
    border-color=#83a598
    default-timeout=5000

    [urgency=critical]
    background-color=#402120
    text-color=#ebdbb2
    border-color=#fb4934
    default-timeout=8000
  '';
  xdg.dataFile."darkman/themes/dark/mango.conf".text = ''
    # MangoWM Theme - Dark (Gruvbox original, medium)
    root_color=0x282828ff
    border_color=0x5a524cff
    focus_color=0xfabd2fff
    drop_color=0xb8bb2655
    split_color=0xfe8019ff
    maximized_screen_color=0x8ec07cff
    urgent_color=0xfb4934ff
    scratchpad_color=0x83a598ff
    global_color=0xd3869bff
    overlay_color=0x8ec07cff

    dim_enable=1
    dim_focused_color=0x00000000
    dim_unfocused_color=0x00000033

    env=GTK_THEME,Adwaita:dark
  '';
  xdg.dataFile."darkman/themes/dark/qt5ct.conf".text = ''
    [ColorScheme]
    active_colors=#ebdbb2, #3c3836, #5a524c, #45403d, #282828, #32302f, #ebdbb2, #ebdbb2, #ebdbb2, #32302f, #282828, #282828, #83a598, #282828, #83a598, #d3869b, #3c3836, #3c3836, #ebdbb2, #928374
    disabled_colors=#ebdbb2, #3c3836, #5a524c, #45403d, #282828, #32302f, #ebdbb2, #ebdbb2, #ebdbb2, #32302f, #282828, #282828, #83a598, #282828, #83a598, #d3869b, #3c3836, #3c3836, #ebdbb2, #928374
    inactive_colors=#ebdbb2, #3c3836, #5a524c, #45403d, #282828, #32302f, #ebdbb2, #ebdbb2, #ebdbb2, #32302f, #282828, #282828, #83a598, #282828, #83a598, #d3869b, #3c3836, #3c3836, #ebdbb2, #928374
  '';
  xdg.dataFile."darkman/themes/dark/qt6ct.conf".text = ''
    [ColorScheme]
    active_colors=#ebdbb2,#3c3836,#5a524c,#45403d,#282828,#32302f,#ebdbb2,#ebdbb2,#ebdbb2,#32302f,#282828,#282828,#83a598,#282828,#83a598,#d3869b,#3c3836,#3c3836,#ebdbb2,#928374,#83a598
    disabled_colors=#ebdbb2,#3c3836,#5a524c,#45403d,#282828,#32302f,#ebdbb2,#ebdbb2,#ebdbb2,#32302f,#282828,#282828,#83a598,#282828,#83a598,#d3869b,#3c3836,#3c3836,#ebdbb2,#928374,#83a598
    inactive_colors=#ebdbb2,#3c3836,#5a524c,#45403d,#282828,#32302f,#ebdbb2,#ebdbb2,#ebdbb2,#32302f,#282828,#282828,#83a598,#282828,#83a598,#d3869b,#3c3836,#3c3836,#ebdbb2,#928374,#83a598
  '';
  xdg.dataFile."darkman/themes/dark/tmux.conf".text = ''
    set-option -g status-position "bottom"
    set-option -g status-style bg=#3c3836,fg=#ebdbb2
    set-option -g status-left '#[bg=#3c3836,fg=#ebdbb2,bold]#{?client_prefix,,  nyx  }#[bg=#83a598,fg=#282828,bold]#{?client_prefix,  void  ,}'
    set-option -g status-right ' Session #S '
    set-option -g window-status-format ' #I #W '
    set-option -g window-status-current-format '#[bg=#83a598,fg=#282828] #I #W#{?window_zoomed_flag, *Z , }'
  '';
  xdg.dataFile."darkman/themes/dark/waybar.css".text = ''
    @define-color bg-main #282828;
    @define-color bg-alt #3c3836;
    @define-color bg-active #83a598;

    @define-color fg-main #ebdbb2;
    @define-color fg-dim #a89984;

    @define-color sel-bg #83a598;
    @define-color sel-fg #282828;

    @define-color border-main #5a524c;
    @define-color border-soft #45403d;
    @define-color border-sel #fb4934;

    @define-color red #fb4934;
    @define-color yellow #fabd2f;
    @define-color yellow-soft #fe8019;
    @define-color green #b8bb26;
    @define-color blue #83a598;
    @define-color cyan #8ec07c;
    @define-color magenta #d3869b;

    @define-color accent #83a598;
  '';
  xdg.dataFile."darkman/themes/dark/zathura".text = ''
    set notification-error-bg "#fb4934ff"
    set notification-error-fg "#ebdbb2ff"
    set notification-warning-bg "#fabd2fff"
    set notification-warning-fg "#282828ff"
    set notification-bg "#282828ff"
    set notification-fg "#ebdbb2ff"
    set completion-bg "#282828ff"
    set completion-fg "#a89984ff"
    set completion-group-bg "#282828ff"
    set completion-group-fg "#a89984ff"
    set completion-highlight-bg "#83a598ff"
    set completion-highlight-fg "#282828ff"
    set index-bg "#282828ff"
    set index-fg "#ebdbb2ff"
    set index-active-bg "#83a598ff"
    set index-active-fg "#282828ff"
    set inputbar-bg "#282828ff"
    set inputbar-fg "#ebdbb2ff"
    set statusbar-bg "#3c3836ff"
    set statusbar-fg "#ebdbb2ff"
    set highlight-color "#fabd2fcc"
    set highlight-active-color "#fe8019ff"
    set default-bg "#282828ff"
    set default-fg "#ebdbb2ff"
    set render-loading true
    set render-loading-fg "#ebdbb2ff"
    set render-loading-bg "#282828ff"

    set recolor-lightcolor "#282828ff"
    set recolor-darkcolor "#ebdbb2ff"
  '';
  xdg.dataFile."darkman/themes/light/bg-hex".text = ''
    fbf1c7
  '';
  xdg.dataFile."darkman/themes/light/btop.theme".text = ''
    theme[main_bg]="#fbf1c7"
    theme[main_fg]="#3c3836"
    theme[title]="#3c3836"
    theme[hi_fg]="#9d0006"
    theme[selected_bg]="#ddccab"
    theme[selected_fg]="#3c3836"
    theme[inactive_fg]="#7c6f64"
    theme[graph_text]="#7c6f64"
    theme[proc_misc]="#79740e"

    theme[cpu_box]="#a89984"
    theme[mem_box]="#a89984"
    theme[net_box]="#a89984"
    theme[proc_box]="#a89984"
    theme[div_line]="#a89984"

    theme[temp_start]="#79740e"
    theme[temp_mid]="#b57614"
    theme[temp_end]="#9d0006"

    theme[cpu_start]="#79740e"
    theme[cpu_mid]="#b57614"
    theme[cpu_end]="#9d0006"

    theme[free_start]="#79740e"
    theme[free_mid]=""
    theme[free_end]=""

    theme[cached_start]="#427b58"
    theme[cached_mid]=""
    theme[cached_end]=""

    theme[available_start]="#076678"
    theme[available_mid]=""
    theme[available_end]=""

    theme[used_start]="#9d0006"
    theme[used_mid]=""
    theme[used_end]=""

    theme[download_start]="#b57614"
    theme[download_mid]=""
    theme[download_end]=""

    theme[upload_start]="#8f3f71"
    theme[upload_mid]=""
    theme[upload_end]=""

  '';
  xdg.dataFile."darkman/themes/light/cmus".text = ''
    set color_win_fg=default
    set color_win_bg=default

    set color_cmdline_bg=default
    set color_cmdline_fg=237
    set color_error=88
    set color_info=136
    set color_separator=250

    set color_statusline_bg=223
    set color_statusline_fg=237
    set color_statusline_progress_bg=223
    set color_statusline_progress_fg=24

    set color_titleline_bg=223
    set color_titleline_fg=24

    set color_win_title_bg=223
    set color_win_title_fg=24

    set color_win_cur=24

    set color_win_cur_sel_bg=223
    set color_win_cur_sel_fg=24

    set color_win_inactive_cur_sel_bg=default
    set color_win_inactive_cur_sel_fg=243

    set color_win_sel_bg=223
    set color_win_sel_fg=237

    set color_win_inactive_sel_bg=default
    set color_win_inactive_sel_fg=243

    set color_win_dir=24
  '';
  xdg.dataFile."darkman/themes/light/fuzzel.ini".text = ''
    [colors]
    background=fbf1c7cc
    text=3c3836ff
    placeholder=928374ff
    input=3c3836ff
    match=b57614ff
    selection=ddccabff
    selection-text=3c3836ff
    selection-match=076678ff
    counter=7c6f64ff
    border=b57614ff
  '';
  xdg.dataFile."darkman/themes/light/fzf".text = ''
    --color=light --color=fg:#3c3836,bg:#fbf1c7,hl:#076678 --color=fg+:#3c3836,bg+:#eee0b7,hl+:#076678 --color=info:#b57614,prompt:#b57614,pointer:#9d0006 --color=marker:#9d0006,spinner:#427b58,header:#076678
  '';
  xdg.dataFile."darkman/themes/light/gtk.ini".text = ''
    [Settings]
    gtk-theme-name=Adwaita
    gtk-icon-theme-name=Adwaita
    gtk-application-prefer-dark-theme=false
  '';
  xdg.dataFile."darkman/themes/light/imv".text = ''
    [options]
    background = #fbf1c7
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
    background-color=#eee0b7
    text-color=#3c3836
    border-color=#a89984

    [urgency=low]
    background-color=#e5d5ad
    text-color=#7c6f64
    border-color=#ddccab
    default-timeout=3000

    [urgency=normal]
    background-color=#eee0b7
    text-color=#3c3836
    border-color=#076678
    default-timeout=5000

    [urgency=critical]
    background-color=#f9e0bb
    text-color=#9d0006
    border-color=#9d0006
    default-timeout=8000
  '';
  xdg.dataFile."darkman/themes/light/mango.conf".text = ''
    # MangoWM Theme - Light (Gruvbox original, medium)
    root_color=0xfbf1c7ff
    border_color=0xa89984ff
    focus_color=0xb57614ff
    drop_color=0x79740e55
    split_color=0xaf3a03ff
    maximized_screen_color=0x427b58ff
    urgent_color=0x9d0006ff
    scratchpad_color=0x076678ff
    global_color=0x8f3f71ff
    overlay_color=0x427b58ff

    dim_enable=1
    dim_focused_color=0x00000000
    dim_unfocused_color=0x3c38361a

    env=GTK_THEME,Adwaita
  '';
  xdg.dataFile."darkman/themes/light/qt5ct.conf".text = ''
    [ColorScheme]
    active_colors=#3c3836, #eee0b7, #f4e8be, #e5d5ad, #a89984, #ddccab, #3c3836, #3c3836, #3c3836, #f4e8be, #fbf1c7, #a89984, #076678, #fbf1c7, #076678, #8f3f71, #eee0b7, #eee0b7, #3c3836, #7c6f64
    disabled_colors=#3c3836, #eee0b7, #f4e8be, #e5d5ad, #a89984, #ddccab, #3c3836, #3c3836, #3c3836, #f4e8be, #fbf1c7, #a89984, #076678, #fbf1c7, #076678, #8f3f71, #eee0b7, #eee0b7, #3c3836, #7c6f64
    inactive_colors=#3c3836, #eee0b7, #f4e8be, #e5d5ad, #a89984, #ddccab, #3c3836, #3c3836, #3c3836, #f4e8be, #fbf1c7, #a89984, #076678, #fbf1c7, #076678, #8f3f71, #eee0b7, #eee0b7, #3c3836, #7c6f64
  '';
  xdg.dataFile."darkman/themes/light/qt6ct.conf".text = ''
    [ColorScheme]
    active_colors=#3c3836,#eee0b7,#f4e8be,#e5d5ad,#a89984,#ddccab,#3c3836,#3c3836,#3c3836,#f4e8be,#fbf1c7,#a89984,#076678,#fbf1c7,#076678,#8f3f71,#eee0b7,#eee0b7,#3c3836,#7c6f64,#076678
    disabled_colors=#3c3836,#eee0b7,#f4e8be,#e5d5ad,#a89984,#ddccab,#3c3836,#3c3836,#3c3836,#f4e8be,#fbf1c7,#a89984,#076678,#fbf1c7,#076678,#8f3f71,#eee0b7,#eee0b7,#3c3836,#7c6f64,#076678
    inactive_colors=#3c3836,#eee0b7,#f4e8be,#e5d5ad,#a89984,#ddccab,#3c3836,#3c3836,#3c3836,#f4e8be,#fbf1c7,#a89984,#076678,#fbf1c7,#076678,#8f3f71,#eee0b7,#eee0b7,#3c3836,#7c6f64,#076678
  '';
  xdg.dataFile."darkman/themes/light/tmux.conf".text = ''
    set-option -g status-position "bottom"
    set-option -g status-style bg=#eee0b7,fg=#3c3836
    set-option -g status-left '#[bg=#eee0b7,fg=#3c3836,bold]#{?client_prefix,,  nyx  }#[bg=#076678,fg=#fbf1c7,bold]#{?client_prefix,  void  ,}'
    set-option -g status-right ' Session #S '
    set-option -g window-status-format ' #I #W '
    set-option -g window-status-current-format '#[bg=#076678,fg=#fbf1c7] #I #W#{?window_zoomed_flag, *Z , }'
  '';
  xdg.dataFile."darkman/themes/light/waybar.css".text = ''
    @define-color bg-main #fbf1c7;
    @define-color bg-alt #eee0b7;
    @define-color bg-active #076678;

    @define-color fg-main #3c3836;
    @define-color fg-dim #7c6f64;

    @define-color sel-bg #076678;
    @define-color sel-fg #fbf1c7;

    @define-color border-main #a89984;
    @define-color border-soft #ddccab;
    @define-color border-sel #9d0006;

    @define-color red #9d0006;
    @define-color yellow #b57614;
    @define-color yellow-soft #af3a03;
    @define-color green #79740e;
    @define-color blue #076678;
    @define-color cyan #427b58;
    @define-color magenta #8f3f71;

    @define-color accent #076678;
  '';
  xdg.dataFile."darkman/themes/light/zathura".text = ''
    set notification-error-bg "#9d0006ff"
    set notification-error-fg "#fbf1c7ff"
    set notification-warning-bg "#b57614ff"
    set notification-warning-fg "#fbf1c7ff"
    set notification-bg "#fbf1c7ff"
    set notification-fg "#3c3836ff"
    set completion-bg "#fbf1c7ff"
    set completion-fg "#7c6f64ff"
    set completion-group-bg "#fbf1c7ff"
    set completion-group-fg "#7c6f64ff"
    set completion-highlight-bg "#076678ff"
    set completion-highlight-fg "#fbf1c7ff"
    set index-bg "#fbf1c7ff"
    set index-fg "#3c3836ff"
    set index-active-bg "#076678ff"
    set index-active-fg "#fbf1c7ff"
    set inputbar-bg "#fbf1c7ff"
    set inputbar-fg "#3c3836ff"
    set statusbar-bg "#eee0b7ff"
    set statusbar-fg "#3c3836ff"
    set highlight-color "#b57614cc"
    set highlight-active-color "#af3a03ff"
    set default-bg "#fbf1c7ff"
    set default-fg "#3c3836ff"
    set render-loading true
    set render-loading-fg "#3c3836ff"
    set render-loading-bg "#fbf1c7ff"

    set recolor-lightcolor "#fbf1c7ff"
    set recolor-darkcolor "#3c3836ff"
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
