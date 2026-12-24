{ config, pkgs, ... }:
{
  programs.gpg = {
    enable = true;
    homedir = "${config.xdg.configHome}/gnupg";
  };
  services.gpg-agent = {
    enable = true;
    enableSshSupport = true;
    defaultCacheTtl = 3600;
    maxCacheTtl = 3600;
    defaultCacheTtlSsh = 3600;
    maxCacheTtlSsh = 3600;
    pinentry.package = pkgs.writeScriptBin "pinentry-fuzzel" (
      "#!${pkgs.bash}/bin/bash\n" + builtins.readFile ./bin/pinentry-fuzzel
    );
    pinentry.program = "pinentry-fuzzel";
  };
}
