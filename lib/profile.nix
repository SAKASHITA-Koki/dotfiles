# Profile -> Input -> HomeManagerConfiguration
{
  name,
  system,
  identity,
  apps,
  theme ? "",
  modules ? [],
  ...
}:
{
  nixpkgs,
  home-manager,
  overlays ? [],
  ...
}:
let
  pkgs = import nixpkgs {
    inherit overlays;
    system = system.architecture;
    config.allowUnfree = true;
  };
in
home-manager.lib.homeManagerConfiguration {
  inherit pkgs;
  modules = [
    { inherit name system identity; }
    ((import ./modularize-apps.nix) apps)
    (if theme == "" then {} else { inherit theme; })
    ../modules/home.nix
    ../options
  ] ++ modules;
}
