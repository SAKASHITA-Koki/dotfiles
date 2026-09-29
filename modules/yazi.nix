{
  config,
  pkgs,
  ...
}:
let
  p = config.palette;
  c = config.colors;
in
{
  home.packages = [ pkgs.yazi ];
  module-shell.abbrs.y = "yazi";
  xdg.configFile = {
    "yazi/yazi.toml".text = "";
    "yazi/keymap.toml".text = "";
    "yazi/theme.toml".text = ''
      # ref: https://github.com/sxyazi/yazi/blob/b65a88075a824e4304dca5428ba05de1404fa635/yazi-config/preset/theme-dark.toml

      [mgr]
      hovered = { bg = "${c.selected.bg}" }
      preview_hovered = { bg = "${c.selected.bg}" }
      border_style = { fg = "${c.normal.border}" }

      [tabs]
      sep_inner = { open = "", close = "" }
      sep_outer = { open = "", close = "" }

      [mode]
      normal_main = { fg = "${c.normal.bg}", bg = "${p.black}", bold = true }
      normal_alt  = { fg = "${c.normal.bg}", bg = "${p.black}" }
      # Select mode
      select_main = { fg = "${c.normal.bg}", bg = "${p.green}", bold = true }
      select_alt  = { fg = "${c.normal.bg}", bg = "${p.green}" }
      # Unset mode
      unset_main = { fg = "${c.normal.bg}", bg = "${p.red}", bold = true }
      unset_alt  = { fg = "${c.normal.bg}", bg = "${p.red}" }

      [indicator]
      parent  = { bg = "${c.selected.bg}" }
      current = { bg = "${c.selected.bg}" }
      preview = { bg = "${c.selected.bg}" }
      padding = { open = "", close = "" }

      [status]
      sep_left  = { open = "", close = "" }
      sep_right = { open = "", close = "" }
    '';
  };
}
