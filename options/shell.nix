{ lib, ... }:
{
  options.module-shell = {
    aliases = lib.mkOption {
      type = lib.types.attrsOf lib.types.str;
      default = {};
      description = "An attribute set of shell aliases to be registered in the user's shell environment.";
    };
    abbrs = lib.mkOption {
      type = lib.types.attrsOf lib.types.str;
      default = {};
      description = "An attribute set of shell abbreviations. If the active shell does not support abbreviations, these may be registered as standard aliases.";
    };
    init = lib.mkOption {
      type = lib.types.lines;
      default = "";
      description = "Shell initialization scripts (e.g., content for .zshrc or .bashrc).";
    };
    path = lib.mkOption {
      type = lib.types.str;
      description = "The absolute path to the default shell executable";
    };
  };
}
