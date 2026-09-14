{ config, lib, ... }:
let
  architectureType = lib.types.enum [
    "aarch64-darwin"
    "aarch64-linux"
    "x86_64-darwin"
    "x86_64-linux"
  ];
in
{
  options.system = {
    architecture = lib.mkOption { type = architectureType; };
    username = lib.mkOption { type = lib.types.str; };
    homeDirectory = lib.mkOption { type = lib.types.str; };
    stateVersion = lib.mkOption { type = lib.types.str; };
  };
}
