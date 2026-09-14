{ lib, ... }:
{
  options.module-navi = {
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
}
