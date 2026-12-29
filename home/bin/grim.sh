#!/bin/sh

dir="$HOME/.local/img/ss"
file="$dir/screenshot_$(date '+%Y-%m-%d_%Hh-%Mm-%Ss').png"
mkdir -p "$dir"

region=$(slurp -d -w 2 -b '#00000044' -c '#ff0000') || exit 1

grim -g "$region" "$file" &&
    wl-copy < "$file" &&
    notify-send "Screenshot" "Copied to clipboard!"
