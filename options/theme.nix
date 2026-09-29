{ config, lib, ... }:
let
  path = ../themes;

  paletteSubmodule = lib.types.submodule {
    options = builtins.mapAttrs (_: mkColorOption) defaultPalette;
    freeformType = lib.types.attrsOf colorType;
  };

  mkColorOption = default: lib.mkOption {
    inherit default;
    type = colorType;
  };

  mkColor = f: {
    __functor = _: f;
    __toString = _: f 0;
  };

  toColorFunc = x:
    if builtins.isString x then (_: x)
    else if lib.isFunction x then x
    else findColor x;

  levelTableType = lib.types.addCheck
    (lib.types.attrsOf lib.types.str)
    (x: !(lib.isFunction x));

  colorType = lib.mkOptionType {
    name = "color";
    description = "color (string, AttrSet[level, string], or level -> string)";
    check = x:
      builtins.isString x
      || lib.isFunction x
      || (builtins.isAttrs x && lib.all builtins.isString (builtins.attrValues x));
    merge = loc: defs: mkColor (toColorFunc (lib.mergeEqualOption loc defs));
  };

  colorFuncType = lib.types.functionTo lib.types.str;

  findColor = color: level:
    let
      candidates = builtins.filter
        (x: x == 0 || sign x == sign level)
        (builtins.map lib.toInt (builtins.attrNames color));
      nearest = builtins.foldl'
        (best: n:
          if best == null || abs (n - level) < abs (best - level) then n else best)
        null
        candidates;
    in
      if nearest == null
      then throw "color level ${toString level} not found; available: ${builtins.concatStringsSep ", " (builtins.attrNames color)}"
      else color.${toString nearest};

  sign = x: if x == 0 then 0 else if x > 0 then 1 else (-1);
  abs = x: if x >= 0 then x else x * (-1);

  defaultPalette = {
    black = {
      "0" = "#000000";
      "5" = "#555555";
    };
    red = {
      "-5" = "#770000";
      "0"  = "#AA0000";
      "5"  = "#FF5555";
    };
    green = {
      "-5" = "#007700";
      "0"  = "#00AA00";
      "5"  = "#55FF55";
    };
    yellow = {
      "-5" = "#775500";
      "0"  = "#AA5500";
      "5"  = "#FFFF55";
    };
    blue = {
      "-5" = "#000077";
      "0"  = "#0000AA";
      "5"  = "#5555FF";
    };
    magenta = {
      "-5" = "#770077";
      "0"  = "#AA00AA";
      "5"  = "#FF55FF";
    };
    cyan = {
      "-5" = "#007777";
      "0"  = "#00AAAA";
      "5"  = "#55FFFF";
    };
    white = {
      "-5" = "#888888";
      "0"  = "#AAAAAA";
      "5"  = "#FFFFFF";
    };
  };

  semanticColorSubmodule = lib.types.submodule {
    options = builtins.mapAttrs
      (_: properties: lib.mkOption { type = mkSemanticColorType properties; })
      {
        surface   = [      "bg"          ];
        normal    = [ "fg" "bg" "border" ];
        primary   = [ "fg" "bg" "border" ];
        secondary = [ "fg" "bg" "border" ];
        focus     = [ "fg" "bg" "border" ];
        selected  = [ "fg" "bg" "border" ];
        disabled  = [ "fg" "bg" "border" ];
        positive  = [ "fg" "bg" "border" ];
        negative  = [ "fg" "bg" "border" ];
        warning   = [ "fg" "bg" "border" ];
        notice    = [ "fg" "bg" "border" ];
      };
    freeformType = lib.types.attrsOf (mkSemanticColorType []);
  };

  mkSemanticColorType = properties:
    lib.types.submodule {
      options = builtins.listToAttrs (builtins.map (name: {
        inherit name;
        value = lib.mkOption { type = colorType; };
      }) properties);
      freeformType = lib.types.attrsOf colorType;
    };

  defaultColors = p:
    let
      expand = color: {
        fg = color;
        bg = color;
        border = color;
      };
    in
    {
      surface = {
        bg = p.black;
      };
      normal = {
        fg = p.white;
        bg = p.black;
        border = p.black;
      };
      primary = {
        fg = p.red;
        bg = p.black;
        border = p.red;
      };
      secondary = {
        fg = p.blue;
        bg = p.black;
        border = p.blue;
      };
      focus = {
        fg = p.white;
        bg = p.black 5;
        border = p.white;
      };
      selected = {
        fg = p.white;
        bg = p.black 5;
        border = p.white;
      };
      disabled = {
        fg = p.black 5;
        bg = p.black;
        border = p.black 5;
      };
      positive = expand p.green;
      negative = expand p.red;
      warning = expand p.yellow;
      notice = expand p.blue;
    };

  presets =
    let
      entries = builtins.readDir path;
      nixFiles = lib.filterAttrs (name: type: type == "regular" && lib.hasSuffix ".nix" name) entries;
    in
    lib.mapAttrs' (fileName: _:
      let
        schema = import (path + "/${fileName}");
        palette = defaultPalette // (schema.palette or {});
        colors = schema.colors or defaultColors;
      in {
        name = lib.removeSuffix ".nix" fileName;
        value = { inherit palette colors; };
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
    palette = lib.mkOption {
      type = paletteSubmodule;
      readOnly = true;
      default = presets.${config.theme}.palette;
      description = "Active color palette";
    };
    colors = lib.mkOption {
      type = semanticColorSubmodule;
      readOnly = true;
      default = (defaultColors config.palette) // (presets.${config.theme}.colors config.palette);
      description = "Active semantic colors";
    };
  };
}
