# ------------------------------------------------------------
# Iceberg
# https://github.com/alacritty/alacritty-theme/blob/master/themes/iceberg.toml
# ------------------------------------------------------------
{
  palette = {
    black = {
      "-5" = "#383b4b";
      "0"  = "#6b7089";
      "5"  = "#abaebc";
    };
    red = {
      "-5" = "#683e44";
      "0"  = "#e27878";
      "5"  = "#ffa5a5";
    };
    green = {
      "-5" = "#555a48";
      "0"  = "#b4be82";
      "5"  = "#d8e1a8";
    };
    yellow = {
      "-5" = "#685044";
      "0"  = "#e2a478";
      "5"  = "#f8c6a5";
    };
    blue = {
      "-5" = "#4d5c73";
      "0"  = "#84a0c6";
      "5"  = "#bdd7f5";
    };
    magenta = {
      "-5" = "#5b5574";
      "0"  = "#a093c7";
      "5"  = "#ded4fa";
    };
    cyan = {
      "-5" = "#4f6871";
      "0"  = "#89b8c2";
      "5"  = "#c5e9f0";
    };
    white = {
      "-5" = "#6b7089";
      "0"  = "#c6c8d1";
      "5"  = "#e8e9ed";
    };
    night = {
      "-5" = "#0f1117";
      "0"  = "#161821";
      "5"  = "#1f2132";
    };
  };
  colors = p: {
    surface = {
      bg = p.night;
    };
    normal = {
      fg = p.white;
      bg = p.night;
      border = p.white (-5);
    };
    primary = {
      fg = p.blue;
      bg = p.blue;
      border = p.blue;
    };
    secondary = {
      fg = p.magenta;
      bg = p.magenta;
      border = p.magenta;
    };
    focus = {
      fg = p.white;
      bg = p.night 5;
      border = p.white;
    };
    selected = {
      fg = p.white;
      bg = p.night 5;
      border = p.white;
    };
    disabled = {
      fg = p.black (-5);
      bg = p.night;
      border = p.black (-5);
    };
  };
}
