{ config, lib, ... }:
{
  options.identity = {
    username = lib.mkOption { type = lib.types.str; };
    email = lib.mkOption { type = lib.types.str; };
    signing-key = lib.mkOption { type = lib.types.str; };
  };
}
