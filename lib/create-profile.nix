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
  aliasesOption = lib.mkOption {
    type = lib.types.attrsOf lib.types.str;
    default = {};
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
      options.shared.aliases = aliasesOption;
      options.shared.abbrs = aliasesOption;
    }
  ] ++ modules;
}
