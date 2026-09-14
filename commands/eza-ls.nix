{ pkgs, ... }:
{
  module-shell.aliases.ls = "eza-ls";
  app = pkgs.writeShellApplication {
    name = "eza-ls";
    runtimeInputs = [ pkgs.eza pkgs.coreutils ];
    text = ''
      if [[ -t 1 ]]; then
        eza --icons "$@"
      else
        ls "$@"
      fi
    '';
  };
}
