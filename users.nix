# One entry per login. Every user gets the common desktop; `modules` adds their own.
{
  void = {
    description = "personal";
    admin = true; # sudo (wheel)
    git = { name = "amrit"; email = "amrit44404@proton.me"; };
    modules = [ ./home/personal.nix ];
  };

  work = {
    description = "work";
    admin = false;
    git = { name = ""; email = ""; };
    modules = [ ./home/work.nix ];
  };
}
