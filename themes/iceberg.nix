{ lib, ... }:
let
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
  mkColorGroupOption = name: colors: lib.mapAttrs (
    colorName: defaultColor: lib.mkOption {
      type = lib.types.str;
      default = defaultColor;
      description = "${name} ${colorName} color code";
    });
in
{
  theme = {
    name = lib.mkOption {
      type = lib.types.str;
      default = "";
      description = "Theme name";
    };
    normal = mkColorGroupOption "Normal" normal;
    bright = mkColorGroupOption "Bright" bright;
    dim = mkColorGroupOption "Dim" dim;
  };
}
