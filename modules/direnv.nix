{
  pkgs,
  ...
}:
{
  home.packages = [ pkgs.direnv pkgs.nix-direnv ];
  module-shell.init = ''
    # FIX
    eval "$(direnv hook zsh)"
  '';
  xdg.configFile."direnv/direnv.toml".text = ''
    [global]
    disable_stdin = true
    hide_env_diff = true
    log_format = "-"
    log_filter = "^$"
  '';
}
