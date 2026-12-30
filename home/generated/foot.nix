# generated from the Arch dotfiles; edit this file, then rebuild
{ pkgs, ... }:
{
  xdg.configFile."foot/foot.ini".text = ''
    include=~/.config/foot/color.ini
    pad=4x3 center
    title=Terminal
    app-id=terminal
    #term=foot
    #term=foot-direct
    #term=xterm-256color
    font=monospace:pixelsize=16, Noto Color Emoji:pixelsize=14
    line-height=14
    vertical-letter-offset=0
    dpi-aware=no
    selection-target=both
    workers=12

    [desktop-notifications]
    inhibit-when-focused=no

    [scrollback]
    lines=5000
    indicator-position=relative
    indicator-format=percentage

    [cursor]
    blink=no

    [bell]
    urgent=yes

    [mouse]
    hide-when-typing=no

    [key-bindings]
    #scrollback-up-page=Mod1+Shift+K
    #scrollback-down-page=Mod1+Shift+J
    font-reset=Mod1+Shift+0
    font-increase=Mod1+Shift+k
    font-decrease=Mod1+Shift+j
    clipboard-paste=Mod1+v
    clipboard-copy=Mod1+c
    #primary-paste=Mod1+p
    #show-urls-launch=Mod1+u
    #show-urls-copy=Mod1+Shift+u
    search-start=Mod1+s

    [url]
    launch=xdg-open ''${url}

    [csd]
    border-width=0

    [tweak]
    delayed-render-lower=1000000
    delayed-render-upper=3000000
    render-timer=none
    surface-bit-depth=8-bit
    pre-apply-damage=yes
    grapheme-shaping=no
    grapheme-width-method=wcswidth
    sixel=yes

    [colors-dark]
    background=282828
    foreground=ebdbb2
    regular0=45403d
    regular1=fb4934
    regular2=b8bb26
    regular3=fabd2f
    regular4=83a598
    regular5=d3869b
    regular6=8ec07c
    regular7=ebdbb2
    bright0=7c6f64
    bright1=fb4934
    bright2=b8bb26
    bright3=fabd2f
    bright4=83a598
    bright5=d3869b
    bright6=8ec07c
    bright7=ebdbb2

    selection-foreground=ebdbb2
    selection-background=45403d
    jump-labels=282828 fabd2f
    search-box-no-match=282828 fb4934
    search-box-match=282828 fabd2f
    urls=83a598

    [colors-light]
    background=fbf1c7
    foreground=3c3836
    regular0=e5d5ad
    regular1=9d0006
    regular2=79740e
    regular3=b57614
    regular4=076678
    regular5=8f3f71
    regular6=427b58
    regular7=3c3836
    bright0=a89984
    bright1=9d0006
    bright2=79740e
    bright3=b57614
    bright4=076678
    bright5=8f3f71
    bright6=427b58
    bright7=3c3836

    selection-foreground=3c3836
    selection-background=e5d5ad
    jump-labels=fbf1c7 b57614
    search-box-no-match=fbf1c7 9d0006
    search-box-match=fbf1c7 b57614
    urls=076678
  '';
  xdg.configFile."foot/bmon.ini".text = ''
    include=~/.config/foot/foot.ini

    [colors-dark]
    regular0=3c3836
    regular7=ebdbb2

    [colors-light]
    regular0=ebdbb2
    regular7=3c3836
    regular4=458588
  '';
}
