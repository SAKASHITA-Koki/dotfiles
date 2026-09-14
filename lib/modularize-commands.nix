paths:
{ lib, pkgs, ... } @ inputs:
let
  normalized-paths = if (builtins.typeOf paths) == "list" then paths else [ paths ];
  commands = map (path: (import path) inputs) normalized-paths;
  modularize = c:
    let
      options = builtins.removeAttrs c [ "app" ];
    in
    lib.recursiveUpdate
      options
      { home.packages = [ c.app ]; };
in
{
  imports = map modularize commands;
}
