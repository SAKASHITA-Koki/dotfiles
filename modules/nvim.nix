{
  pkgs,
  ...
}:
{
  home.packages = [ pkgs.neovim ];
  shared.abbrs.nv = "nvim";
  xdg.configFile."nvim" = {
    source = ../config/nvim;
    recursive = false;
  };
}
