{ config, lib, ... }:

let
  path = ../themes;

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

  presets =
    let
      entries = builtins.readDir path;
      nixFiles = lib.filterAttrs (name: type: type == "regular" && lib.hasSuffix ".nix" name) entries;
    in
    lib.mapAttrs' (fileName: _:
      let
        rawTheme = import (path + "/${fileName}");
        completeTheme = lib.recursiveUpdate defaultPalette rawTheme;
      in {
        name = lib.removeSuffix ".nix" fileName;
        value = completeTheme;
      }
    ) nixFiles;
  names = builtins.attrNames presets;
in
{
  options = {
    theme = lib.mkOption {
      type = lib.types.enum names;
      default = if builtins.hasAttr "default" presets then "default" else (builtins.head names);
      description = "Active color theme name";
    };

    colors = lib.mkOption {
      type = colorPaletteType;
      readOnly = true;
      default = presets.${config.theme};
      description = "Active color palette";
    };
  };
}
