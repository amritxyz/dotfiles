# User apps, from nixos-unstable. Library headers (sdl, raylib...) live in shells.nix.
{ pkgs, lib, ... }:
{
  home.packages = with pkgs; [
    # base
    (lib.setPrio 11 clang) clang-tools # below the gcc wrapper (10), so cc is gcc
    gcc gnumake binutils pkg-config autoconf automake patch
    pulsemixer wlr-randr
    # daemons, deps
    mako kanshi wl-mirror libnotify fcft
    libsForQt5.qtwayland libsForQt5.qt5ct qt6.qtwayland kdePackages.qt6ct
    # wm (used by keybinds and scripts)
    fuzzel slurp swaybg grim wl-clipboard wl-clip-persist wtype waybar
    cliphist playerctl pulseaudio satty xclip xdg-utils
    # apps, bloat
    foot qbittorrent neovim zathura sqlitebrowser libreoffice
    # cli
    fzf cmatrix calcurse fastfetch hugo unzip zip p7zip unrar
    yt-dlp bc tree pass gh tree-sitter
    # terminal
    lf (tesseract.override { enableLanguages = [ "eng" "nep" ]; }) tmux bleachbit
    ripgrep newsboat aerc senpai soju chafa ffmpegthumbnailer mediainfo lesspipe
    atool bmon btop poppler-utils
    # media
    mpv cmus imv darktable imagemagick ffmpeg wf-recorder audacity
    # dev, build
    git-lfs git-filter-repo zig zls rustup go jdk nodejs php
    (python3.withPackages (p: [ p.pip ])) pyright typescript wabt wasmtime
    cmake ninja meson maven typst
    # dev_ext, windows compat, ext, android
    gdb valgrind sshfs docker-compose
    wineWow64Packages.stable emscripten android-tools scrcpy
  ];
}
