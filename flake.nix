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
      (import ./lib/profile.nix) (import path) { inherit nixpkgs home-manager; };
    darwin-25-05 = profile nixpkgs-25-05-darwin home-manager-25-05;
  in
  {
    homeConfigurations = {
      imac2017 = darwin-25-05 ./profiles/imac2017.nix;
    };
  };
}
