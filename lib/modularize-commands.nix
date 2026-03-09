{ lib, ... }:
paths:
{ pkgs, ... } @ inputs:
let
  normalized-paths = if (builtins.typeOf paths) == "list" then paths else [ paths ];
  commands = map (path: (import path) inputs) normalized-paths;
in
{
  home.packages = map (c: c.app) commands;
  shared = lib.foldl' lib.recursiveUpdate {} (map (c: c.shared or {}) commands);
}
