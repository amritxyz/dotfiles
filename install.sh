#!/usr/bin/env bash
# Run from the NixOS installer ISO:  sudo bash install.sh
# ERASES the selected disk.
set -euo pipefail
cd "$(dirname "$(readlink -f "$0")")"

die() { echo "error: $*" >&2; exit 1; }
nix_() { nix --extra-experimental-features "nix-command flakes" "$@"; }

[ "$(id -u)" -eq 0 ] || die "run with sudo"
[ -d /sys/firmware/efi ] || die "boot the installer in UEFI mode"
mountpoint -q /mnt && die "/mnt is already mounted"

lsblk -d -o NAME,SIZE,MODEL,TRAN
read -rp "Disk to install on (e.g. nvme0n1): " name
[ -b "/dev/$name" ] || die "no such disk"
disk="/dev/$name"
for id in /dev/disk/by-id/*; do
	case "$id" in *-part*|*/wwn-*|*eui.*) continue ;; esac
	[ "$(readlink -f "$id")" = "/dev/$name" ] && { disk="$id"; break; }
done

read -rp "Encrypt the root partition with LUKS? [y/N] " e
case "$e" in y|Y) encrypt=true ;; *) encrypt=false ;; esac

echo "EVERYTHING on $disk will be destroyed."
read -rp "Type the disk name ($name) to confirm: " again
[ "$again" = "$name" ] || die "aborted"

printf '# Written by install.sh. `disk` gets ERASED by disko.\n{\n  disk = "%s";\n  encrypt = %s;\n}\n' \
	"$disk" "$encrypt" > hosts/nyx/vars.nix
nixos-generate-config --no-filesystems --show-hardware-config > hosts/nyx/hardware.nix
# flakes in a git repo only see tracked files
[ -d .git ] && git add -A

nix_ run .#disko -- --mode destroy,format,mount --flake .#nyx
nixos-install --flake .#nyx --no-root-passwd

users=$(nix_ eval --raw .#userNames)
for u in $users; do
	echo "Set the password for $u"
	until nixos-enter --root /mnt -c "passwd $u"; do :; done
done

# keep the config (with this machine's hardware.nix) on the new system
dest=/mnt/home/void/.local/git-repos
mkdir -p "$dest"
cp -rT . "$dest/dotfiles"
nixos-enter --root /mnt -c "chown -R void:users /home/void/.local"

echo "Done. Reboot, log in, then run: bash ~/.local/git-repos/dotfiles/post-install.sh"
