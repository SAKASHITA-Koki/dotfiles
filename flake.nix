{
  description = "System configurations";

  inputs = {
    nixpkgs.url = "github:nixos/nixpkgs?ref=nixpkgs-unstable";
    nixpkgs-macos-ventura.url = "github:nixos/nixpkgs/nixpkgs-25.05-darwin";
    home-manager.url = "github:nix-community/home-manager";
  };

  outputs = {
    self,
    nixpkgs,
    nixpkgs-macos-ventura,
    home-manager,
    ...
  } @ inputs:
  let
    localLib = import ./lib { inherit (nixpkgs) lib; };
    create-profile = nixpkgs: profile-path: (import profile-path) {
      inherit nixpkgs home-manager inputs;
      create-profile = localLib.create-profile;
    };
    ventura = create-profile nixpkgs-macos-ventura;
  in
  {
    homeConfigurations = {
      imac2017 = ventura ./profiles/imac2017-default.nix;
    };
  };
}
