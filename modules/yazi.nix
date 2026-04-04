{
  pkgs,
  ...
}:
{
  home.packages = [ pkgs.yazi ];
  shared.abbrs.y = "yazi";
  xdg.configFile = {
    "yazi/yazi.toml".text = "";
    "yazi/keymap.toml".text = "";
    "yazi/theme.toml".text = ''
      # ref: https://github.com/sxyazi/yazi/blob/b65a88075a824e4304dca5428ba05de1404fa635/yazi-config/preset/theme-dark.toml

      [mgr]
      hovered = { bg = "#1e2132" }
      preview_hovered = { bg = "#1e2132" }
      border_style = { fg = "#6b7089" }

      [tabs]
      sep_inner = { open = "", close = "" }
      sep_outer = { open = "", close = "" }

      [mode]
      normal_main = { fg = "#17171b", bg = "#818596", bold = true }
      normal_alt  = { fg = "#c6c8d1", bg = "#2e313f" }
      # Select mode
      select_main = { fg = "#161821", bg = "#b4be82", bold = true }
      select_alt  = { fg = "#c6c8d1", bg = "#2e313f" }
      # Unset mode
      unset_main = { bg = "red", bold = true }
      unset_alt  = { fg = "#c6c8d1", bg = "#2e313f" }

      [indicator]
      parent  = { bg = "#1e2132" }
      current = { bg = "#1e2132" }
      preview = { bg = "#1e2132" }
      padding = { open = "", close = "" }

      [status]
      sep_left  = { open = "", close = "" }
      sep_right = { open = "", close = "" }
    '';
  };
}
