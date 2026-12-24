#!/usr/bin/env bash
# Run once per user after first login. These live in your own git repos, outside Nix.
set -euo pipefail

clone() { [ -d "$2" ] || git clone --depth=1 "$1" "$2"; }

clone https://codeberg.org/amrit/nvim.git "$HOME/.config/nvim"
clone https://codeberg.org/amritxyz/arch-wall.git "$HOME/.local/share/arch-wall"
echo "For GPG and pass run pass-setup.sh."
