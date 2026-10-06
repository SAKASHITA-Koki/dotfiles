{ config, lib, ... }:
let
  themesDir = ../themes;
  defaultPalette = {
    black   = {                   "0" = "#000000"; "5" = "#555555"; };
    red     = { "-5" = "#770000"; "0" = "#aa0000"; "5" = "#ff5555"; };
    green   = { "-5" = "#007700"; "0" = "#00aa00"; "5" = "#55ff55"; };
    yellow  = { "-5" = "#775500"; "0" = "#aa5500"; "5" = "#ffff55"; };
    blue    = { "-5" = "#000077"; "0" = "#0000AA"; "5" = "#5555FF"; };
    magenta = { "-5" = "#770077"; "0" = "#AA00AA"; "5" = "#FF55FF"; };
    cyan    = { "-5" = "#007777"; "0" = "#00AAAA"; "5" = "#55FFFF"; };
    white   = { "-5" = "#888888"; "0" = "#AAAAAA"; "5" = "#FFFFFF"; };
  };
  semanticColorSchema = {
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
  defaultSemanticColors = p: {
    surface   = p.black;
    normal    = { "fg" = p.white; "bg" = p.black; "border" = p.white; };
    primary   = p.red;
    secondary = p.yellow;
    focus     = { "fg" = p.white;   "bg" = p.black 5; "border" = p.white; };
    selected  = { "fg" = p.white;   "bg" = p.black 5; "border" = p.white; };
    disabled  = { "fg" = p.black 5; "bg" = p.black;   "border" = p.black 5; };
    positive  = p.green;
    negative  = p.red;
    warning   = p.yellow;
    notice    = p.blue;
  };


  mkColorToken = mkOffsetColorToken 0;
  mkOffsetColorToken = offset: name: f: {
    inherit name;
    __functor = _: level: mkOffsetColorToken (level + offset) name f;
    __toString = _: f offset;
  };


  baseColorNames = builtins.attrNames defaultPalette;
  isColorToken = x: builtins.isAttrs x && x ? __functor && x ? name;
  isColorString = x:
    builtins.isString x
    && builtins.match "#[0-9a-fA-F]{6}" x != null;
  isLevelKey = k:
    builtins.match "0|-?[1-9]|-?10" k != null;
  isLevelTable = x:
    builtins.isAttrs x
    && x ? "0"
    && lib.all isLevelKey (builtins.attrNames x)
    && lib.all isColorString (builtins.attrValues x);
  isColorFunc = x: !(isColorToken x) && lib.isFunction x;
  isColorValue = x:
    isColorString x
    || isColorFunc x
    || isLevelTable x;
  isColorTokenSource = x:
    builtins.isAttrs x
    && x ? name
    && x ? value
    && builtins.elem x.name baseColorNames
    && isColorValue x.value;
  isColorTokenizable = x: isColorToken x || isColorTokenSource x || isColorValue x;
  inferBaseColorName = hex:
    let
      channel = i: lib.fromHexString (builtins.substring (1 + 2 * i) 2 hex);
      r = channel 0;
      g = channel 1;
      b = channel 2;
      max = lib.max r (lib.max g b);
      min = lib.min r (lib.min g b);
      value = max;
      chroma = value - min;
      sector =
        let
          x = if min == r then b - g else if min == g then r - b else g - r;
          k = if min == r then 7 else if min == g then 11 else 3;
        in if chroma != 0
          then lib.mod ((2 * x + k * chroma) / (2 * chroma)) 6
          else 0;
      names = [ "red" "yellow" "green" "cyan" "blue" "magenta" ];
    in
      if value < 50 then "black"
      else if chroma < 50 then (if value < 128 then "black" else "white")
      else builtins.elemAt names sector;


  toColorFunc = x:
    if isColorString x then (_: x)
    else if isColorFunc x then x
    else if isLevelTable x then findColor x
    else throw "invalid color value: ${lib.generators.toPretty { } x}";
  toColorToken = x:
    if isColorToken x then x
    else if isColorTokenSource x then mkColorToken x.name (toColorFunc x.value)
    else if isColorValue x then
      let f = toColorFunc x;
      in mkColorToken (inferBaseColorName (f 0)) f
    else throw "invalid color: ${lib.generators.toPretty { } x}";


  # colorValue -> colorToken
  colorValueType = lib.mkOptionType {
    name = "colorValue";
    description = "string, AttrSet[level, string], level -> string";
    check = isColorValue;
    merge = loc: defs:
      let
        name = builtins.elemAt loc (builtins.length loc - 1);
        value = lib.mergeEqualOption loc defs;
      in
        mkColorToken name (toColorFunc value);
  };
  # <colorToken | colorTokenSource> -> colorToken
  colorTokenSourceType = lib.mkOptionType {
    name = "colorTokenSource";
    description = "<colorValue> | { name = <baseColorName>; value = <colorValue> }";
    check = isColorTokenizable;
    merge = loc: defs: toColorToken (lib.mergeEqualOption loc defs);
  };
  # <colorToken | colorTokenSource | AttrSet[string, <colorToken | colorTokenSource>]>
  # -> AttrSet[string, colorToken]
  colorUnitType = { required ? [ ], expandTo ? required }:
    lib.mkOptionType {
      name = "colorUnit";
      description =
        if required != [ ] then "color, or { ${builtins.concatStringsSep ", " required} } of colors"
        else if expandTo != [ ] then "color, or attrset of colors"
        else "attrset of colors";
      check = x:
        (isColorTokenizable x && expandTo != [ ])
        || (
          builtins.isAttrs x
          && !(isColorTokenizable x)
          && lib.all (k: builtins.hasAttr k x) required
          && lib.all isColorTokenizable (builtins.attrValues x));
      merge = loc: defs:
        let value = lib.mergeEqualOption loc defs;
        in if isColorTokenizable value
          then lib.genAttrs expandTo (_: toColorToken value)
          else builtins.mapAttrs (_: toColorToken) value;
    };


  paletteSubmodule = lib.types.submodule {
    options = builtins.mapAttrs
      (_: default: lib.mkOption { inherit default; type = colorValueType; })
      defaultPalette;
    freeformType = lib.types.attrsOf colorTokenSourceType;
  };
  semanticColorSubmodule = lib.types.submodule {
    options = lib.mapAttrs
      (_: required: lib.mkOption { type = colorUnitType { inherit required; }; })
      semanticColorSchema;
    freeformType = lib.types.attrsOf (colorUnitType { expandTo = [ "fg" "bg" "border" ]; });
  };


  mergeSemanticColors = defaults: overrides:
    let
      mergeUnit = name: v:
        if isColorTokenizable v
        then v
        else if builtins.hasAttr name defaults
        then defaults.${name} // v
        else v;
    in defaults // lib.mapAttrs mergeUnit overrides;
  expandDefaultSemanticColors = builtins.mapAttrs
    (name: unit:
      if builtins.hasAttr name semanticColorSchema
      then if isColorTokenizable unit
        then lib.genAttrs semanticColorSchema.${name} (_: unit)
        else unit
      else unit);


  presets =
    let
      entries = lib.filterAttrs
        (name: type: type == "regular" && lib.hasSuffix ".nix" name)
        (builtins.readDir themesDir);
      default = {
        palette = defaultPalette;
        colors = _: { };
      };
    in
      { inherit default; } // lib.mapAttrs'
        (fileName: _:
          let preset = import (themesDir + "/${fileName}");
          in {
            name = lib.removeSuffix ".nix" fileName;
            value = {
              palette = defaultPalette // (preset.palette or {});
              colors = preset.colors or (_: { });
            };
          })
        entries;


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
in
{
  options = {
    theme = lib.mkOption {
      type = lib.types.enum (builtins.attrNames presets);
      default = "default";
      description = "Active color theme name";
    };
    palette = lib.mkOption {
      type = paletteSubmodule;
      readOnly = true;
      default = presets.${config.theme}.palette;
      description = "Active color palette (base colors + extra colors)";
    };
    colors = lib.mkOption {
      type = semanticColorSubmodule;
      readOnly = true;
      default =
        let
          defaults = expandDefaultSemanticColors (defaultSemanticColors config.palette);
          overrides = expandDefaultSemanticColors (presets.${config.theme}.colors config.palette);
        in mergeSemanticColors defaults overrides;
      description = "Active semantic colors";
    };
  };
}
