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
    background=1d2021
    foreground=d4be98
    regular0=3c3836
    regular1=ea6962
    regular2=a9b665
    regular3=d8a657
    regular4=7daea3
    regular5=d3869b
    regular6=89b482
    regular7=d4be98
    bright0=7c6f64
    bright1=ea6962
    bright2=a9b665
    bright3=d8a657
    bright4=7daea3
    bright5=d3869b
    bright6=89b482
    bright7=ddc7a1

    selection-foreground=d4be98
    selection-background=45403d
    jump-labels=1d2021 d8a657
    search-box-no-match=1d2021 ea6962
    search-box-match=1d2021 d8a657
    urls=7daea3

    [colors-light]
    background=f9f5d7
    foreground=654735
    regular0=eee0b7
    regular1=c14a4a
    regular2=6c782e
    regular3=b47109
    regular4=45707a
    regular5=945e80
    regular6=4c7a5d
    regular7=654735
    bright0=a89984
    bright1=c14a4a
    bright2=6c782e
    bright3=b47109
    bright4=45707a
    bright5=945e80
    bright6=4c7a5d
    bright7=4f3829

    selection-foreground=654735
    selection-background=eee0b7
    jump-labels=f9f5d7 b47109
    search-box-no-match=f9f5d7 c14a4a
    search-box-match=f9f5d7 b47109
    urls=45707a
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
