{
  pkgs,
  ...
}:
{
  home.packages = [ pkgs.direnv pkgs.nix-direnv ];
  shared.shell-init = ''
    # FIX
    eval "$(direnv hook zsh)"
  '';
}
