{ pkgs, ... }:
{
  shared.aliases.ls = "eza-ls";
  home.packages = [
    (pkgs.writeShellApplication {
      name = "eza-ls";
      runtimeInputs = [ pkgs.eza pkgs.coreutils ];
      text = ''
        if [[ -t 1 ]]; then
          eza --icons "$@"
        else
          ${pkgs.coreutils}/bin/ls "$@"
        fi
      '';
    })
  ];
}
