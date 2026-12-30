# Only for the personal user.
{ ... }:
{
  imports = [
    ./generated/aerc.nix
    ./generated/data.nix
    ./generated/newsboat.nix
    ./generated/seedMail.nix
    ./generated/nixpkgs.nix
  ];
}
