{
  pkgs,
  ...
}:
{
  home.packages = [ pkgs.zoxide ];
  shared.shell-init = ''
    eval "$(zoxide init zsh)"
  '';
  shared.aliases.cd = "z";
}
