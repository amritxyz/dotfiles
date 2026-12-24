# Dotfiles

**Personal NixOS flake for my minimalist Wayland setup using [Mango](https://github.com/mangowm/mango).**

---

## Installation

> [!WARNING]
> **The installer erases the disk.** First copy these off the machine: `~/.config/gnupg`, `~/.local/share/pass`, SSH keys, your Firefox profile, and everything you care about in `~/.local` and `/opt/void`.

Boot the NixOS 26.11 ISO (UEFI), connect to the network with `nmtui`, then:

```bash
nix-shell -p git
git clone https://github.com/amritxyz/dotfiles.git
cd dotfiles
sudo bash install.sh
```

Reboot, log in on tty1 (Mango starts), then run once per user:

```bash
bash /home/void/.local/git-repos/dotfiles/post-install.sh
```

The `work` user can't read void's home, so clone the repo or copy the script for them.

---

## What's Included

You can see the included packages *[here](home/packages.nix)* (apps) and *[here](modules/packages.nix)* (system tools).

- Dynamic Wayland compositor: [**Mango**](https://mangowm.github.io)
- Themed with [**Adwaita**](https://gnome.pages.gitlab.gnome.org/libadwaita)
- Managed with [**Home Manager**](https://github.com/nix-community/home-manager)
- Minimal configs for:
  - [Waybar](https://waybar.org)
  - [Foot terminal](https://codeberg.org/dnkl/foot)
  - [Fuzzel](https://codeberg.org/dnkl/fuzzel)
  - [Zathura](https://github.com/pwmt/zathura)
  - [Fastfetch](https://github.com/fastfetch-cli/fastfetch)
  - [Waylock](https://codeberg.org/ifreund/waylock)
  - [Tmux](https://github.com/tmux/tmux)
  - [Lf terminal file manager](https://github.com/gokcehan/lf)

---

## Daily Use

| Task | Command |
|---|---|
| Try app config or dotfile changes (your user only, no sudo, lasts until reboot) | `hms` |
| Keep changes; apply packages, services, users, system | `nrs` |
| Update all versions | `nix flake update`, then `nrs` |
| Update only the newest apps | `nix flake update nixpkgs-unstable`, then `nrs` |
| C / SDL / raylib shell (also `#mingw`, `#wasi`) | `nix develop ~/.local/git-repos/dotfiles#c` |

Commit `flake.lock` and `hosts/nyx/hardware.nix`. To roll back, pick an older generation from the boot menu.
