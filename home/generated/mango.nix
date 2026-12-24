# generated from the Arch dotfiles; edit this file, then rebuild
{ pkgs, ... }:
{
  xdg.configFile."mango/ani_fast.conf".text = ''
    # Fast: quick and crisp
    animations=1
    layer_animations=1
    animation_type_open=zoom
    animation_type_close=zoom
    layer_animation_type_open=fade
    layer_animation_type_close=fade
    zoom_initial_ratio=0.94
    zoom_end_ratio=0.94
    animation_fade_in=1
    animation_fade_out=1
    fade_in_begin_opacity=0.4
    fade_out_begin_opacity=0.8
    animation_duration_open=150
    animation_duration_close=120
    animation_duration_move=170
    animation_duration_tag=180
    animation_duration_focus=0
    animation_curve_open=0.22,1.0,0.36,1.0
    animation_curve_move=0.22,1.0,0.36,1.0
    animation_curve_tag=0.22,1.0,0.36,1.0
    animation_curve_close=0.25,1.0,0.5,1.0
    animation_curve_opacity_fade_in=0.22,1.0,0.36,1.0
    animation_curve_opacity_fade_out=0.5,0.5,0.5,0.5
    tag_animation_direction=1
  '';
  xdg.configFile."mango/ani_no.conf".text = ''
    # Animations
    animations=0
    layer_animations=0
    animation_fade_in=0
    animation_fade_out=0
    animation_duration_focus=0
  '';
  xdg.configFile."mango/ani_slow.conf".text = ''
    # Slow: relaxed and fluid
    animations=1
    layer_animations=1
    animation_type_open=zoom
    animation_type_close=zoom
    layer_animation_type_open=fade
    layer_animation_type_close=fade
    zoom_initial_ratio=0.90
    zoom_end_ratio=0.90
    animation_fade_in=1
    animation_fade_out=1
    fade_in_begin_opacity=0.2
    fade_out_begin_opacity=0.8
    animation_duration_open=400
    animation_duration_close=320
    animation_duration_move=450
    animation_duration_tag=450
    animation_duration_focus=200
    animation_curve_open=0.22,1.0,0.36,1.0
    animation_curve_move=0.22,1.0,0.36,1.0
    animation_curve_tag=0.22,1.0,0.36,1.0
    animation_curve_close=0.25,1.0,0.5,1.0
    animation_curve_focus=0.22,1.0,0.36,1.0
    animation_curve_opacity_fade_in=0.22,1.0,0.36,1.0
    animation_curve_opacity_fade_out=0.5,0.5,0.5,0.5
    tag_animation_direction=1
  '';
  xdg.configFile."mango/autostart.sh".text = ''
    #!/usr/bin/env bash
    #
    # MangoWM Autostart Script

    set +e

    # Current theme mode
    MODE=$(cat ~/.config/mango/mode 2>/dev/null || cat ~/.local/share/darkman/mode 2>/dev/null || echo "light")
    if [ "$MODE" = "dark" ]; then
        GTK_THEME="Adwaita:dark"
        GTK_NAME="Adwaita-dark"
        COLOR_SCHEME="prefer-dark"
        BG="1d2021"
    else
        GTK_THEME="Adwaita:light"
        GTK_NAME="Adwaita"
        COLOR_SCHEME="prefer-light"
        BG="f9f5d7"
    fi

    # GNOME / GTK settings
    gsettings set org.gnome.desktop.interface color-scheme "$COLOR_SCHEME"
    gsettings set org.gnome.desktop.interface gtk-theme "$GTK_NAME"
    gsettings set org.gnome.desktop.interface cursor-theme 'Adwaita'
    gsettings set org.gnome.desktop.interface cursor-size 16
    gsettings set org.gnome.desktop.interface font-name 'sans 12'
    gsettings set org.gnome.desktop.interface monospace-font-name 'mono 9'
    gsettings set org.gnome.desktop.wm.preferences button-layout 'none'
    gsettings set org.gnome.desktop.wm.preferences action-double-click-titlebar 'none'
    gsettings set org.gnome.desktop.wm.preferences action-middle-click-titlebar 'none'
    gsettings set org.gnome.desktop.wm.preferences titlebar-font 'none'

    # Portals
    systemctl --user restart xdg-desktop-portal >/dev/null 2>&1 &

    # Clipboard management
    wl-clip-persist --clipboard regular --reconnect-tries 0 >/dev/null 2>&1 &
    wl-paste --type text --watch cliphist store >/dev/null 2>&1 &

    # Environment first, so services inherit it
    dbus-update-activation-environment --systemd WAYLAND_DISPLAY DISPLAY XDG_CURRENT_DESKTOP GTK_THEME="$GTK_THEME"
    systemctl --user restart xdg-desktop-portal &

    foot --server >/dev/null 2>&1 &
    waybar >/dev/null 2>&1 &
    swaybg -c "$BG" >/dev/null 2>&1 &
    ${pkgs.polkit_gnome}/libexec/polkit-gnome-authentication-agent-1 &
  '';
  xdg.configFile."mango/autostart.sh".executable = true;
  xdg.configFile."mango/bind.conf".text = ''
    # Keybindings

    # Config Reload & Session Control
    bind=SUPER+SHIFT,r,reload_config

    # Terminal & Application Launchers
    bindn=SUPER,Return,spawn,footclient
    bindn=ALT+CTRL,Return,spawn,footclient
    bindn=SUPER,w,spawn,firefox
    bindn=SUPER+SHIFT,w,spawn,firefox --private-window
    bindn=SUPER,d,spawn_shell,pkill -x fuzzel || ~/.local/bin/fuzzel.sh
    bindn=ALT,space,spawn_shell,pkill -x fuzzel || ~/.local/bin/fuzzel.sh
    bindn=ALT,d,spawn_shell,pkill -x fuzzel || ~/.local/bin/fuzzel.sh
    bindn=SUPER+CTRL,t,spawn,qbittorrent
    bindn=SUPER+SHIFT,b,spawn,bleachbit
    bindn=SUPER,i,spawn,footclient -e lf
    bindn=SUPER+SHIFT,n,spawn,footclient -e newsboat

    # Scratchpads
    bindn=SUPER+SHIFT,Return,toggle_named_scratchpad,spterm,none,footclient -a spterm
    bindn=SUPER,apostrophe,toggle_named_scratchpad,spcalc,none,footclient -a spcalc -e bc -lq
    bindn=SUPER,Escape,toggle_named_scratchpad,sptop,none,footclient -a sptop -e btop
    bindn=SUPER,p,toggle_named_scratchpad,spmixer,none,footclient -a spmixer -e pulsemixer
    bindn=SUPER+SHIFT,i,toggle_named_scratchpad,spcmus,none,footclient -a spcmus -e cmus
    bindn=SUPER,s,toggle_named_scratchpad,spscterm,none,footclient --app-id spscterm

    # Special Tag / General Scratchpad
    # bindn=SUPER,s,toggle_special_tag
    # bindn=SUPER+SHIFT,s,tag_special_tag
    # bindn=SUPER+CTRL,s,tag_special_silent
    # bindn=SUPER,grave,toggle_scratchpad

    # Window Management
    bindn=SUPER,q,killclient
    bindn=ALT,q,killclient
    bindn=SUPER,r,togglefloating
    bindn=SUPER,f,togglefullscreen
    bindn=SUPER+SHIFT,f,togglefakefullscreen
    bindn=SUPER,space,zoom
    bindn=ALT,s,toggleglobal
    bindn=SUPER,o,spawn_shell,pkill -x fuzzel || ~/.local/bin/snippet.sh
    bindn=SUPER+SHIFT,o,spawn_shell,pkill -x fuzzel || ~/.local/bin/pass-type
    bindn=SUPER,n,spawn_shell,pkill -x fuzzel || ~/.local/bin/notes.sh
    bindn=SUPER,e,spawn_shell,pkill -x fuzzel || ~/.local/bin/emoji.sh

    # Focus & Stack
    bindn=SUPER,j,focusstack,next
    bindn=SUPER,k,focusstack,prev
    bindn=SUPER+SHIFT,j,exchange_stack_client,next
    bindn=SUPER+SHIFT,k,exchange_stack_client,prev
    bind=SUPER,h,setmfact,-0.05
    bind=SUPER,l,setmfact,+0.05

    # Directional Focus and Exchange
    bindn=ALT,Left,focusdir,left
    bindn=ALT,Right,focusdir,right
    bindn=ALT,Up,focusdir,up
    bindn=ALT,Down,focusdir,down
    bindn=SUPER+SHIFT,Left,exchange_client,left
    bindn=SUPER+SHIFT,Right,exchange_client,right
    bindn=SUPER+SHIFT,Up,exchange_client,up
    bindn=SUPER+SHIFT,Down,exchange_client,down

    # Layouts
    bindn=SUPER,t,setlayout,tile
    bindn=SUPER+SHIFT,t,setlayout,vertical_tile
    bindn=SUPER,m,setlayout,monocle
    bindn=SUPER+SHIFT,m,setlayout,deck

    # Gaps Management
    bindn=SUPER,a,togglegaps
    bindn=SUPER+SHIFT,a,reload_config
    bind=SUPER,z,incgaps,3
    bind=SUPER+SHIFT,z,incgaps,-3

    # Tag Behavior
    # View Tag (1..9, 0=all)
    bindn=SUPER,1,view,1,0
    bindn=SUPER,2,view,2,0
    bindn=SUPER,3,view,3,0
    bindn=SUPER,4,view,4,0
    bindn=SUPER,5,view,5,0
    bindn=SUPER,6,view,6,0
    bindn=SUPER,7,view,7,0
    bindn=SUPER,8,view,8,0
    bindn=SUPER,9,view,9,0
    bindn=SUPER,0,view,0

    # Toggle View Tag (view multiple tags together)
    bindn=SUPER+CTRL,1,toggleview,1
    bindn=SUPER+CTRL,2,toggleview,2
    bindn=SUPER+CTRL,3,toggleview,3
    bindn=SUPER+CTRL,4,toggleview,4
    bindn=SUPER+CTRL,5,toggleview,5
    bindn=SUPER+CTRL,6,toggleview,6
    bindn=SUPER+CTRL,7,toggleview,7
    bindn=SUPER+CTRL,8,toggleview,8
    bindn=SUPER+CTRL,9,toggleview,9

    # Tag Client (move client to tag and follow)
    bindn=SUPER+SHIFT,1,tag,1,0
    bindn=SUPER+SHIFT,2,tag,2,0
    bindn=SUPER+SHIFT,3,tag,3,0
    bindn=SUPER+SHIFT,4,tag,4,0
    bindn=SUPER+SHIFT,5,tag,5,0
    bindn=SUPER+SHIFT,6,tag,6,0
    bindn=SUPER+SHIFT,7,tag,7,0
    bindn=SUPER+SHIFT,8,tag,8,0
    bindn=SUPER+SHIFT,9,tag,9,0
    bindn=SUPER+SHIFT,0,tag,0

    # Toggle Tag (client on multiple tags)
    bindn=SUPER+CTRL+SHIFT,1,toggletag,1
    bindn=SUPER+CTRL+SHIFT,2,toggletag,2
    bindn=SUPER+CTRL+SHIFT,3,toggletag,3
    bindn=SUPER+CTRL+SHIFT,4,toggletag,4
    bindn=SUPER+CTRL+SHIFT,5,toggletag,5
    bindn=SUPER+CTRL+SHIFT,6,toggletag,6
    bindn=SUPER+CTRL+SHIFT,7,toggletag,7
    bindn=SUPER+CTRL+SHIFT,8,toggletag,8
    bindn=SUPER+CTRL+SHIFT,9,toggletag,9

    # Tag Navigation
    bindn=SUPER,Tab,view,-1,0
    bindn=SUPER,g,viewtoleft,0
    bindn=SUPER,semicolon,viewtoright,0
    bindn=SUPER+SHIFT,g,tagtoleft,0
    bindn=SUPER+SHIFT,semicolon,tagtoright,0
    bindn=SUPER,Left,viewtoleft,0
    bindn=SUPER,Right,viewtoright,0

    # Monitor Management
    bindn=ALT+SHIFT,h,focusmon,left
    bindn=ALT+SHIFT,l,focusmon,right
    bindn=ALT+SHIFT,Left,focusmon,left
    bindn=ALT+SHIFT,Right,focusmon,right
    bindn=SUPER+SHIFT,h,tagmon,left
    bindn=SUPER+SHIFT,l,tagmon,right

    # System, Utilities, Screenshots
    bindn=SUPER+SHIFT,q,spawn_shell,pkill -x fuzzel || ~/.local/bin/syslock
    bindn=SUPER,b,spawn_shell,pkill -x waybar || waybar
    bindn=SUPER+SHIFT,u,spawn_shell,pkill -x swaybg || swaybg
    bindn=ALT+SHIFT,b,spawn_shell,pkill -x fuzzel || ~/.local/bin/blue.sh
    bindn=SUPER,BackSpace,spawn_shell,pkill -x fuzzel || ~/.local/bin/switch-theme.sh
    bindn=SUPER+SHIFT,BackSpace,spawn,~/.local/bin/rm_ani.sh
    # bindn=SUPER,BackSpace,spawn,~/.local/bin/rec
    bindn=SUPER,c,spawn_shell,pkill -x slurp || ~/.local/bin/color_picker.sh
    bindn=SUPER+SHIFT,s,spawn_shell,pkill -x slurp || ~/.local/bin/grim.sh
    bindn=SUPER,x,spawn_shell,pkill -x slurp || ~/.local/bin/tmp_preview_grim.sh
    bindn=SUPER+SHIFT,x,spawn_shell,pkill -x slurp || ~/.local/bin/tmp_grim.sh
    bindn=SUPER,F11,spawn_shell,mpv --untimed --no-cache --no-osc --no-input-default-bindings --profile=low-latency --input-conf=/dev/null --title=webcam $(ls /dev/video* 2>/dev/null | tail -n 1)

    # Audio & Brightness Controls
    bind=none,XF86AudioRaiseVolume,spawn,wpctl set-volume @DEFAULT_AUDIO_SINK@ 5%+
    bind=none,F12,spawn,wpctl set-volume @DEFAULT_AUDIO_SINK@ 5%+
    bind=none,XF86AudioLowerVolume,spawn,wpctl set-volume @DEFAULT_AUDIO_SINK@ 5%-
    bind=none,F11,spawn,wpctl set-volume @DEFAULT_AUDIO_SINK@ 5%-
    bindn=none,XF86AudioMute,spawn,wpctl set-mute @DEFAULT_AUDIO_SINK@ toggle
    bindn=none,F10,spawn,wpctl set-mute @DEFAULT_AUDIO_SINK@ toggle
    bindn=none,XF86AudioMicMute,spawn,pactl set-source-mute @DEFAULT_SOURCE@ toggle
    bind=none,F9,spawn,wpctl set-volume @DEFAULT_AUDIO_SINK@ 0%

    bind=none,XF86MonBrightnessUp,spawn,brightnessctl set 2%+
    bind=none,XF86MonBrightnessDown,spawn,brightnessctl set 2%-
    bind=ALT,p,spawn,brightnessctl set 2%+
    bind=ALT,l,spawn,brightnessctl set 2%-

    # Media Player Controls
    bind=none,XF86AudioPlay,spawn,playerctl play-pause
    bind=none,XF86AudioNext,spawn,playerctl next
    bind=none,XF86AudioPrev,spawn,playerctl previous

    # Mouse Button Bindings
    mousebind=SUPER,btn_left,moveresize,curmove
    mousebind=SUPER,btn_right,moveresize,curresize
    # mousebind=SUPER,btn_middle,zoom
    mousebind=SUPER,btn_middle,togglemaximizescreen,0

    # Resize windows
    bind=SUPER+SHIFT+CTRL,h,resizewin,-50,+0
    bind=SUPER+SHIFT+CTRL,l,resizewin,+50,+0
    bind=SUPER+SHIFT+CTRL,k,resizewin,+0,-50
    bind=SUPER+SHIFT+CTRL,j,resizewin,+0,+50

    # Move windows
    bind=CTRL+SHIFT+ALT,h,movewin,-50,+0
    bind=CTRL+SHIFT+ALT,l,movewin,+50,+0
    bind=CTRL+SHIFT+ALT,k,movewin,+0,-50
    bind=CTRL+SHIFT+ALT,j,movewin,+0,+50

    # Axis & Gestures
    axisbind=SUPER,UP,toggleoverview
    axisbind=SUPER,DOWN,toggleoverview

    # gesturebind=none,left,3,focusdir,left
    # gesturebind=none,right,3,focusdir,right
    # gesturebind=none,up,3,focusdir,up
    # gesturebind=none,down,3,focusdir,down
    # gesturebind=none,left,4,viewtoright_have_client
    # gesturebind=none,right,4,viewtoleft_have_client

    gesturebind=none,right,3,viewprev_have_client
    gesturebind=none,left,3,viewnext_have_client
    gesturebind=none,up,3,toggleoverview
    gesturebind=none,down,3,toggleoverview
  '';
  xdg.configFile."mango/config.conf".text = ''
    # MangoWM Main Configuration

    # Effect & Decoration
    blur=0
    blur_layer=0
    shadows=0
    layer_shadows=0
    shadow_only_floating=1

    border_radius=0
    no_radius_when_single=1
    no_border_when_single=0
    focused_opacity=1.0
    unfocused_opacity=1.0

    # Inactive Dimming
    dim_enable=1

    # Master-Stack Layout
    new_is_master=1
    default_master_factor=0.55
    default_master_count=1
    tag_num=9
    smart_gaps=0
    circle_layout=tile,monocle,deck

    # Monocle
    monocle_tab_mode=0
    deck_tab_mode=0

    # Scroller Layout Setting
    scroller_structs=20
    scroller_default_proportion=0.8
    scroller_focus_center=0
    scroller_prefer_center=0
    edge_scroller_pointer_focus=1
    scroller_default_proportion_single=1.0
    scroller_proportion_preset=0.5,0.8,1.0

    # Scratchpad Settings
    scratchpad_width_ratio=0.8
    scratchpad_height_ratio=0.8
    single_scratchpad=1
    scratchpad_cross_monitor=0

    # Overview Settings
    hotarea_size=10
    enable_hotarea=0
    overview_gap_inner=5
    overview_gap_outer=30

    # Window Manager Behavior
    axis_bind_apply_timeout=100
    focus_on_activate=1
    sloppy_focus=0
    warp_cursor=1
    focus_cross_monitor=1
    focus_cross_tag=0
    view_current_to_back=1
    enable_floating_snap=1
    snap_distance=32
    cursor_size=24
    cursor_theme=Adwaita
    cursor_hide_timeout=3
    allow_tearing=1
    hdr_depth=1
    drag_tile_to_tile=1
    drag_warp_cursor=1
    xwayland_persistence=1
    sync_obj_enable=1

    # Keyboard Settings
    repeat_rate=90
    repeat_delay=250
    numlock_on=1
    xkb_rules_layout=us
    xkb_rules_options=caps:swapescape,ctrl:menu_rctrl

    # Trackpad & Mouse Settings
    disable_trackpad=0
    tap_to_click=1
    tap_and_drag=1
    drag_lock=1
    mouse_natural_scrolling=0
    trackpad_natural_scrolling=0
    trackpad_disable_while_typing=1
    mouse_accel_profile=1
    mouse_accel_speed=0.8

    # Appearance: Gaps & Borders
    gap_inner_horizontal=10
    gap_inner_vertical=10
    gap_outer_horizontal=20
    gap_outer_vertical=10
    border_px=2

    # Sub-configs
    source=./theme.conf
    source=./env.conf
    source=./bind.conf
    source=./rule.conf
    source=./monitor.conf
    source=./tag.conf
    source=./ani.conf

    # Autostart
    exec_once=~/.config/mango/autostart.sh
  '';
  xdg.configFile."mango/env.conf".text = ''
    # MangoWM Environment Variables
    env=XCURSOR_SIZE,24
    env=XCURSOR_THEME,Adwaita

    # Wayland backends
    env=CLUTTER_BACKEND,wayland
    env=ECORE_EVAS_ENGINE,wayland-egl
    env=SAL_USE_VCLPLUGIN,gtk3
    env=GSK_RENDERER,vulkan
    env=GDK_BACKEND,wayland,x11,*
    env=QT_QPA_PLATFORM,wayland;xcb
    env=QT_QPA_PLATFORMTHEME,qt5ct
    env=QT_STYLE_OVERRIDE,kvantum
    env=QT_AUTO_SCREEN_SCALE_FACTOR,1
    env=SDL_VIDEODRIVER,wayland,x11
    env=MOZ_ENABLE_WAYLAND,1
    env=ELECTRON_OZONE_PLATFORM_HINT,wayland
    env=ELM_ENGINE,wayland_egl
    env=OZONE_PLATFORM,wayland
    env=NO_AT_BRIDGE,1
    env=WLR_DRM_NO_ATOMIC,1
    env=WLR_RENDERER,vulkan

    # Hardware acceleration
    env=LIBVA_DRIVER_NAME,iHD
    env=VDPAU_DRIVER,va_gl
    env=ANV_DEBUG,video-decode,video-encode

    # Session identifiers
    env=XDG_CURRENT_DESKTOP,mango
    env=XDG_SESSION_DESKTOP,mango
    env=XDG_SESSION_TYPE,wayland

    #
    #########################################################
    #
    # env=XCURSOR_SIZE,24
    # env=XCURSOR_THEME,Adwaita
    #
    # # Wayland first, X11 fallback
    # env=GDK_BACKEND,wayland,x11,*
    # env=QT_QPA_PLATFORM,wayland;xcb
    # env=SDL_VIDEODRIVER,wayland,x11
    # env=MOZ_ENABLE_WAYLAND,1
    # env=ELECTRON_OZONE_PLATFORM_HINT,wayland
    #
    # # Qt theming and Java compatibility
    # env=QT_QPA_PLATFORMTHEME,qt6ct
    # env=QT_STYLE_OVERRIDE,kvantum
    # env=QT_WAYLAND_DISABLE_WINDOWDECORATION,1
    # env=_JAVA_AWT_WM_NONREPARENTING,1
    #
    # env=LIBVA_DRIVER_NAME,iHD
    #
    # env=XDG_CURRENT_DESKTOP,mango
    # env=XDG_SESSION_DESKTOP,mango
    # env=XDG_SESSION_TYPE,wayland
  '';
  xdg.configFile."mango/monitor.conf".text = ''
    # Monitor Rules
    monitor_rule=name:HDMI-A-1,width:1920,height:1080,refresh:60,x:-1920,y:0,scale:1
    monitor_rule=name:eDP-1,width:1920,height:1200,refresh:60,x:0,y:0,scale:1
  '';
  xdg.configFile."mango/rule.conf".text = ''
    # Window & Layer Rules

    # Spawn scratchpads on full-screen at top
    float_full_to_top=1

    # Swallow
    window_rule=app_id:^spterm$,is_term:1
    window_rule=app_id:^spscterm$,is_term:1
    window_rule=app_id:^terminal$,is_term:1
    window_rule=app_id:^foot$,is_term:1
    window_rule=app_id:^footclient$,is_term:1
    window_rule=app_id:^St$,is_term:1
    window_rule=app_id:^alacritty$,is_term:1
    window_rule=app_id:^kitty$,is_term:1

    # Allow swallowing terminal
    window_rule=app_id:.*zathura.*,no_swallow:0,is_floating:0
    window_rule=app_id:^imv.*,no_swallow:0,is_floating:0

    # no_swallow & Floating Window Overrides
    window_rule=app_id:^float_win$,is_floating:1,no_swallow:1,is_term:1
    window_rule=title:^float_win$,is_floating:1,no_swallow:1,is_term:1
    window_rule=app_id:^float_term$,is_floating:1,is_term:1
    window_rule=title:^float_term$,is_floating:1,is_term:1
    window_rule=app_id:^fterm$,is_floating:1,is_term:1
    window_rule=app_id:^floatterm$,is_floating:1,is_term:1

    # Named Scratchpads
    window_rule=app_id:^spterm$,is_term:1,is_named_scratchpad:1,width:1400,height:900
    window_rule=app_id:^spcalc$,is_named_scratchpad:1,width:600,height:400
    window_rule=app_id:^sptop$,is_named_scratchpad:1,width:1400,height:900
    window_rule=app_id:^spmixer$,is_named_scratchpad:1,width:1000,height:600
    window_rule=app_id:^spcmus$,is_named_scratchpad:1,width:1400,height:900
    window_rule=app_id:^spscterm$,is_term:1,is_named_scratchpad:1,width:1800,height:1080

    # Tag Assignments
    window_rule=app_id:^Gimp$,tags:9
    window_rule=app_id:^bg$,tags:8

    # Dialogs & Floating Applications
    window_rule=title:^Open$,is_floating:1,is_overlay:1
    window_rule=title:^Choose Files$,is_floating:1,is_overlay:1
    window_rule=title:^Save As$,is_floating:1,is_overlay:1
    window_rule=title:^Confirm to replace files$,is_floating:1,is_overlay:1
    window_rule=title:^File Operation Progress$,is_floating:1,is_overlay:1
    window_rule=title:^webcam$,is_floating:1,is_overlay:1

    window_rule=app_id:^xdg-desktop-portal-gtk$,is_floating:1,is_overlay:1
    window_rule=app_id:^blueman-manager$,is_floating:1,is_overlay:1
    window_rule=app_id:^com.gabm.satty$,is_overlay:1
    window_rule=app_id:^polkit-gnome-authentication-agent-1$,is_floating:1,is_overlay:1
    window_rule=app_id:^Pinentry-gtk$,is_floating:1,is_overlay:1
    # window_rule=is_priority_overlay:1,is_floating:1,app_id:^(polkit-gnome-authentication-agent-1)$

    # Immediate tearing for gaming
    window_rule=app_id:^steam_app_genshin$,force_tearing:1

    # Strict sizing adherence / Fake maximize
    window_rule=app_id:^org.gnome.SystemMonitor$,force_fake_maximize:1
    window_rule=app_id:^org.gnome.gThumb$,force_fake_maximize:1
    window_rule=app_id:^firefox$,force_fake_maximize:1

    # Layer Rules
    layer_rule=layer_name:waybar,no_blur:1,no_animation:1
    layer_rule=layer_name:launcher,no_blur:1,no_animation:1
    layer_rule=layer_name:fuzzel,no_blur:1,no_animation:1
    layer_rule=layer_name:selection,no_blur:1,no_animation:1
    layer_rule=layer_name:slurp,no_blur:1,no_animation:1
    layer_rule=layer_name:notifications,no_blur:1,no_animation:1
    layer_rule=layer_name:swaync-control-center,no_blur:1,no_animation:1,no_shadow:1
    layer_rule=layer_name:swaync-notification-window,no_blur:1,no_animation:1,no_shadow:1
  '';
  xdg.configFile."mango/tag.conf".text = ''
    # Tag Rules
    tag_rule=id:1,layout_name:tile
    tag_rule=id:2,layout_name:tile
    tag_rule=id:3,layout_name:tile
    tag_rule=id:4,layout_name:tile
    tag_rule=id:5,layout_name:tile
    tag_rule=id:6,layout_name:tile
    tag_rule=id:7,layout_name:tile
    tag_rule=id:8,layout_name:tile
    tag_rule=id:9,layout_name:tile
  '';
}
