apps:
{  pkgs, lib, ... }:
let
  normalizeApp = value:
    if builtins.isString value
    then { package = pkgs.${value}; }
    else {
      package = pkgs.${value.name};
      command = value.command;
    };
in
{
  apps = lib.mapAttrs (_: normalizeApp) apps;
}
