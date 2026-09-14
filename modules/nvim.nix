{
  pkgs,
  ...
}:
{
  home.packages = [ pkgs.neovim ];
  module-shell.abbrs.nv = "nvim";
  xdg.configFile."nvim" = {
    source = ../config/nvim;
    recursive = false;
  };
}
