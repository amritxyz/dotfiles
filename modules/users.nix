{ lib, users, unstable, userjs, ... }:
{
  # Passwords are set by install.sh, never stored in the repo.
  users.users = lib.mapAttrs (_: u: {
    isNormalUser = true;
    inherit (u) description;
    homeMode = "700"; # users cannot read each other's files
    extraGroups = [ "networkmanager" "video" ] ++ lib.optional u.admin "wheel";
  }) users;

  # scratch/backup area used by your scripts, one per user
  systemd.tmpfiles.rules = lib.concatLists (lib.mapAttrsToList (n: _: [
    "d /opt/${n} 0700 ${n} users -"
    "d /opt/${n}/bak 0700 ${n} users -"
    "d /opt/${n}/git-repos 0700 ${n} users -"
  ]) users);

  home-manager = {
    useGlobalPkgs = true;
    useUserPackages = true;
    backupFileExtension = "backup";
    overwriteBackup = true;
    users = lib.mapAttrs (name: u: {
      imports = [ ../home ] ++ u.modules;
      _module.args.account = u;
      _module.args.pkgs = unstable;
      home.enableNixpkgsReleaseCheck = false; # release Home Manager on unstable packages, on purpose
      home.username = name;
      home.homeDirectory = "/home/${name}";
      home.stateVersion = "26.11";
    }) users;
    extraSpecialArgs = { inherit userjs; };
  };
}
