{ pkgs, ... }:
let
  schemas = p: "${p}/share/gsettings-schemas/${p.name}";
in
{
  programs.mango.enable = true;
  programs.dconf.enable = true;
  xdg.portal.enable = true;
  xdg.portal.wlr.enable = true;
  xdg.portal.extraPortals = [ pkgs.xdg-desktop-portal-gtk ];

  # lets the plain `gsettings` command in autostart.sh find its schemas
  environment.sessionVariables.XDG_DATA_DIRS = [ (schemas pkgs.gsettings-desktop-schemas) ];

  security.polkit.enable = true;
  security.rtkit.enable = true;
  security.pam.services.waylock = { };

  services.pipewire = {
    enable = true;
    alsa.enable = true;
    pulse.enable = true;
  };

  hardware.bluetooth = {
    enable = true;
    powerOnBoot = true;

    settings = {
      Policy = {
        AutoEnable = true;
      };
    };
  };

  hardware.graphics = {
    enable = true;
    enable32Bit = true;
    extraPackages = with pkgs; [ intel-media-driver vpl-gpu-rt libvpl ];
  };

  fonts.packages = with pkgs; [
    hack-font dejavu_fonts liberation_ttf carlito caladea nerd-fonts.symbols-only
    inter noto-fonts noto-fonts-color-emoji gyre-fonts
  ];

  fonts.fontconfig.defaultFonts = {
    monospace = [ "Hack" ];
    sansSerif = [ "Inter" ];
    serif = [ "Noto Serif" ];
    emoji = [ "Noto Color Emoji" ];
  };

  virtualisation.docker.rootless = {
    enable = true; # per user: personal and work containers stay separate
    setSocketVariable = true;
  };
}
