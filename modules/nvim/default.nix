{ config, lib, pkgs, ... }:
{
  config = {
    home.packages = [ pkgs.neovim ];
    module-shell.abbrs.nv = "nvim";
    xdg.configFile."nvim/init.lua".text = config.module-nvim.init;
  };
  options.module-nvim.init = lib.mkOption { type = lib.types.lines; };
  imports = [
    ./options
  ];
}
