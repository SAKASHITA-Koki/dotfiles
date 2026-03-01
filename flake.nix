{
  description = "System configurations";

  inputs = {
    nixpkgs.url = "github:nixos/nixpkgs?ref=nixpkgs-unstable";
    nixpkgs-macos-ventura.url = "github:nixos/nixpkgs/nixpkgs-25.05-darwin";
    home-manager.url = "github:nix-community/home-manager";
  };

  outputs = inputs: {
    homeConfigurations = {
      imac2017 = import ./profiles/imac2017-default.nix inputs;
    };
  };
}
