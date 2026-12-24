{ ... }:
{
  imports = [
    ./hardware.nix
    ./disko.nix
    ../../modules/base.nix
    ../../modules/desktop.nix
    ../../modules/packages.nix
    ../../modules/users.nix
    ../../modules/power.nix
  ];
  networking.hostName = "nyx";
  system.stateVersion = "26.11";
}
