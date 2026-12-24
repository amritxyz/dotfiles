# System tools, on the stable release. User apps live in home/packages.nix.
{ pkgs, ... }:
{
  environment.systemPackages = with pkgs; [
    git wget curl file dmidecode nettools inetutils openssh openssl
    man-pages bash-completion
    # tied to the system: PAM, gsettings, drivers
    waylock polkit_gnome glib adwaita-icon-theme libva-utils brightnessctl
  ];
}
