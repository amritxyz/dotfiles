{ lib, account, ... }:
{
  programs.git = {
    enable = true;
    lfs.enable = true;
    settings = {
      user = lib.filterAttrs (_: v: v != "") account.git // { useConfigOnly = true; };
      core.editor = "nvim";
      gpg.program = "gpg";
      init.defaultBranch = "main";
      submodule.recurse = true;
    };
  };
}
