{ config, pkgs, userjs, ... }:

let
  addon = slug: {
    installation_mode = "force_installed";
    install_url = "https://addons.mozilla.org/firefox/downloads/latest/${slug}/latest.xpi";
    private_browsing = true;
  };
in
{
  programs.firefox = {
    enable = true;
    configPath = "${config.xdg.configHome}/mozilla/firefox";
    package = pkgs.firefox;

    policies.ExtensionSettings = {
      "uBlock0@raymondhill.net" = addon "ublock-origin";
      "addon@darkreader.org" = addon "darkreader";
      "{446900e4-71c2-419f-a6a7-df9c091e268b}" = addon "bitwarden-password-manager";
      "tridactyl.vim@cmcaine.co.uk" = addon "tridactyl-vim";
    };

    profiles.default = {
      id = 0;
      isDefault = true;
      extraConfig = builtins.readFile "${userjs}/fast.js";
    };

    profiles.defult-1 = {
      id = 1;
      isDefault = false;
      extraConfig = builtins.readFile "${userjs}/fast.js";
    };
  };
}
