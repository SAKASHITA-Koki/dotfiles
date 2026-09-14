{
  pkgs,
  ...
}:
{
  imports = [
    ../navi
  ];
  module-shell.init = ''
    navi-widget() {
      BUFFER="navi"
      zle accept-line
    }
    zle -N navi-widget
    bindkey '^k' navi-widget
  '';
}
