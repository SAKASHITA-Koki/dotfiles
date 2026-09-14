{
  config,
  pkgs,
  ...
}:
let
  c = config.theme.colors;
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
      hovered = { bg = "${c.normal.black}" }
      preview_hovered = { bg = "${c.normal.black}" }
      border_style = { fg = "${c.bright.black}" }

      [tabs]
      sep_inner = { open = "", close = "" }
      sep_outer = { open = "", close = "" }

      [mode]
      normal_main = { fg = "${c.background}", bg = "${c.bright.black}", bold = true }
      normal_alt  = { fg = "${c.foreground}", bg = "${c.normal.black}" }
      # Select mode
      select_main = { fg = "${c.background}", bg = "${c.normal.green}", bold = true }
      select_alt  = { fg = "${c.foreground}", bg = "${c.normal.black}" }
      # Unset mode
      unset_main = { fg = "${c.background}", bg = "${c.normal.red}", bold = true }
      unset_alt  = { fg = "${c.foreground}", bg = "${c.normal.black}" }

      [indicator]
      parent  = { bg = "${c.normal.black}" }
      current = { bg = "${c.normal.black}" }
      preview = { bg = "${c.normal.black}" }
      padding = { open = "", close = "" }

      [status]
      sep_left  = { open = "", close = "" }
      sep_right = { open = "", close = "" }
    '';
  };
}
