# Shared by every user.
{ ... }:
{
  imports = [
    # this dir
    ./cursor.nix
    ./shell.nix
    ./git.nix
    ./gtk.nix
    ./gpg.nix
    ./desktop.nix
    ./theme-apply.nix
    ./packages.nix
    ./firefox.nix

    # generated dirs
    ./generated/cmus.nix
    ./generated/fastfetch.nix
    ./generated/foot.nix
    ./generated/fuzzel.nix
    ./generated/kanshi.nix
    ./generated/lf.nix
    ./generated/mako.nix
    ./generated/mango.nix
    ./generated/misc.nix
    ./generated/mpv.nix
    ./generated/portal.nix
    ./generated/qt.nix
    ./generated/seedApps.nix
    ./generated/theme.nix
    ./generated/tmux.nix
    ./generated/waybar.nix
    ./generated/zathura.nix
    ./generated/nixpkgs.nix
  ];

  home.file.".local/bin" = {
    source = ./bin;
    recursive = true;
  };
}
