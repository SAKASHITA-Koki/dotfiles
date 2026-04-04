{
  pkgs,
  ...
}:
{
  home.packages = [ pkgs.bat ];
  xdg.configFile."bat/config".text = ''
    --theme="base16"
  '';
}
