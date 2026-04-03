{ lib, ... }:
{
  shared = {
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
    shell-init = lib.mkOption {
      type = lib.types.lines;
      default = "";
      description = "Shell initialization scripts (e.g., content for .zshrc or .bashrc).";
    };
    shell = lib.mkOption {
      type = lib.types.str;
      default = "";
      description = "The absolute path to the default shell executable";
    };
  };
  modules = {
    navi = {
      cheat-dir = lib.mkOption {
        type = lib.types.str;
        default = "navi/cheats";
        description = "The directory where navi cheat files are placed, relative to config.xdg.configHome.";
      };
      cheats = lib.mkOption {
        type = lib.types.attrsOf lib.types.lines;
        default = {};
        description = "Attribute set of navi cheatsheet contents, where keys are filenames and values are the text of the cheats.";
      };
    };
  };
}
