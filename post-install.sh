#!/usr/bin/env bash
set -euo pipefail

clone() { [ -d "$2" ] || git clone --depth=1 "$1" "$2"; }

clone https://codeberg.org/amrit/nvim.git "$HOME/.config/nvim"
echo "For GPG and pass run pass-setup.sh."
