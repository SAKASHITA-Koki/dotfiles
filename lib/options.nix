{ lib, ... }:
{
  shared = {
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
      type = lib.types.str;
      default = "";
    };
  };
}
