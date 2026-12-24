{
  description = "nyx - reproducible NixOS";

  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/nixos-26.11";
    # user apps (home/packages.nix); the system stays on the release above
    nixpkgs-unstable.url = "github:NixOS/nixpkgs/nixos-unstable";
    home-manager = {
      url = "github:nix-community/home-manager/release-26.11";
      inputs.nixpkgs.follows = "nixpkgs";
    };
    disko = {
      url = "github:nix-community/disko";
      inputs.nixpkgs.follows = "nixpkgs";
    };
    userjs = {
      url = "git+https://codeberg.org/amritxyz/user.js";
      flake = false;
    };
  };

  outputs = { nixpkgs, nixpkgs-unstable, home-manager, disko, userjs, ... }:
    let
      system = "x86_64-linux";
      pkgs = nixpkgs.legacyPackages.${system};
      unstable = import nixpkgs-unstable { inherit system; config.allowUnfree = true; };
      users = import ./users.nix;
      host = import ./hosts/nyx/vars.nix;
    in
    {
      nixosConfigurations.nyx = nixpkgs.lib.nixosSystem {
        specialArgs = { inherit users host unstable userjs; };
        modules = [
          disko.nixosModules.disko
          home-manager.nixosModules.home-manager
          ./hosts/nyx
        ];
      };

      userNames = toString (builtins.attrNames users);
      packages.${system}.disko = disko.packages.${system}.disko;
      devShells.${system} = import ./shells.nix { inherit pkgs; };
    };
}
