{ config, lib, ... }:

let
  path = ../themes;
  cfg = config.theme;

  colorOption = lib.mkOption {
    type = lib.types.nullOr lib.types.str;
    default = null;
  };

  colorPaletteType = lib.types.submodule {
    options = {
      foreground = colorOption;
      background = colorOption;
      normal = lib.mapAttrs (_: _: colorOption) {
        black = "";
        red = "";
        green = "";
        yellow = "";
        blue = "";
        magenta = "";
        cyan = "";
        white = "";
        gray = "";
      };
      bright = lib.mapAttrs (_: _: colorOption) {
        black = "";
        red = "";
        green = "";
        yellow = "";
        blue = "";
        magenta = "";
        cyan = "";
        white = "";
        gray = "";
      };
      dim = lib.mapAttrs (_: _: colorOption) {
        black = "";
        red = "";
        green = "";
        yellow = "";
        blue = "";
        magenta = "";
        cyan = "";
        white = "";
        gray = "";
      };
    };
  };

  defaultPalette = {
    foreground = "#AAAAAA";
    background = "#000000";
    normal = {
      black = "#000000";
      red = "#AA0000";
      green = "#00AA00";
      yellow = "#AA5500";
      blue = "#0000AA";
      magenta = "#AA00AA";
      cyan = "#00AAAA";
      white = "#AAAAAA";
      gray = "#555555";
    };
    bright = {
      black = "#555555";
      red = "#FF5555";
      green = "#55FF55";
      yellow = "#FFFF55";
      blue = "#5555FF";
      magenta = "#FF55FF";
      cyan = "#55FFFF";
      white = "#FFFFFF";
      gray = "#AAAAAA";
    };
    dim = {
      black = "#333333";
      red = "#770000";
      green = "#007700";
      yellow = "#775500";
      blue = "#000077";
      magenta = "#770077";
      cyan = "#007777";
      white = "#888888";
      gray = "#444444";
    };
  };

  loadThemesFromDir = dir:
    if builtins.pathExists dir then
      let
        entries = builtins.readDir dir;
        nixFiles = lib.filterAttrs (name: type: type == "regular" && lib.hasSuffix ".nix" name) entries;
      in
      lib.mapAttrs' (fileName: _:
        let
          rawTheme = import (dir + "/${fileName}");
          completeTheme = lib.recursiveUpdate defaultPalette rawTheme;
        in {
          name = lib.removeSuffix ".nix" fileName;
          value = completeTheme;
        }
      ) nixFiles
    else
      { default = defaultPalette; };

  presetThemes = loadThemesFromDir path;
in
{
  options.theme = {
    active = lib.mkOption {
      type = lib.types.enum (builtins.attrNames cfg.themes);
      default = if builtins.hasAttr "default" cfg.themes then "default" else (builtins.head (builtins.attrNames cfg.themes));
      description = "Active color theme name";
    };

    themes = lib.mkOption {
      type = lib.types.attrsOf colorPaletteType;
      default = presetThemes;
      description = "Set of available themes";
    };

    colors = lib.mkOption {
      type = colorPaletteType;
      readOnly = true;
      default = cfg.themes.${cfg.active};
      description = "Active color palette";
    };
  };
}
