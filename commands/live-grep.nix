{ pkgs, ... }:
{
  module-shell.abbrs.frg = "live-grep";
  app = pkgs.writeShellApplication {
    name = "live-grep";
    runtimeInputs = [
      pkgs.ripgrep
      pkgs.bat
      pkgs.coreutils
      pkgs.fzf
      pkgs.gnused
    ];
    text = ''
      rg_prefix="rg --column --line-number --no-heading --color=always --smart-case "
      # shellcheck disable=SC2016
      fzf --bind "start:reload:''${rg_prefix} {q} || true" \
          --bind "change:reload:''${rg_prefix} {q} || true" \
          --ansi --phony --query "''${1:-}" \
          --preview '
            file=$(echo {} | cut -f 1 -d :)
            line=$(echo {} | cut -f 2 -d :)
            if [ -n "''${file}" ]; then
              if [ -n "''${line}" ]; then
                bat --color=always --line-range "$(( (line - 5) > 0 ? (line - 5) : 0 )):" -H "''${line}" "''${file}"
              else
                bat --color=always "''${file}"
              fi
            fi
          ' | cut -f 1 -d ":"
    '';
  };
}
