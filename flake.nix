{
  description = "System configurations";

  inputs = {
    nixpkgs-25-05-darwin.url = "github:nixos/nixpkgs/nixpkgs-25.05-darwin";
    home-manager-25-05.url = "github:nix-community/home-manager/release-25.05";
  };

  outputs = {
    self,
    nixpkgs-25-05-darwin,
    home-manager-25-05,
    ...
  }:
  let
    profile = nixpkgs: home-manager: path:
      let
        p = import path;
        value = (import ./lib/profile.nix) p { inherit nixpkgs home-manager; };
        name = p.name;
      in
      { inherit name value; };
    darwin-25-05 = profile nixpkgs-25-05-darwin home-manager-25-05;
  in
  {
    homeConfigurations = builtins.listToAttrs [
      (darwin-25-05 ./profiles/imac2017.nix)
    ];
  };
}
