{
  pkgs,
  ...
}:
{
  home.packages = [ pkgs.zoxide ];
  module-shell.init = ''
    eval "$(zoxide init zsh)"
  '';
  module-shell.aliases.cd = "z";
}
