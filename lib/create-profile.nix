{ lib }:
{
  system,
  username,
  homeDirectory,
  nixpkgs,
  home-manager,
  inputs,
  modules ? [],
  overlays ? [],
  ...
}:
let
  pkgs = import nixpkgs {
    inherit system overlays;
    config.allowUnfree = true;
  };
in
home-manager.lib.homeManagerConfiguration {
  inherit pkgs;
  extraSpecialArgs = { inherit inputs; };
  modules = [
    {
      config.home = {
        username = username;
        homeDirectory = homeDirectory;
        stateVersion = "25.05";
      };
      config.xdg.enable = true;
      config.programs.home-manager.enable = true;
      options.shared = {
        aliases = lib.mkOption {
          type = lib.types.attrsOf lib.types.str;
          default = {};
        };
        abbrs = lib.mkOption {
          type = lib.types.attrsOf lib.types.str;
          default = {};
        };
        shell-init = lib.mkOption {
          type = lib.types.lines;
          default = "";
        };
        shell = lib.mkOption {
          type = lib.types.package;
          description = "The main shell package used in this profile (e.g., pkgs.zsh or pkgs.fish).";
        };
      };
    }
  ] ++ modules;
}
