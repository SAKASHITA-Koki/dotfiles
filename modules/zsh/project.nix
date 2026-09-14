{
  pkgs,
  ...
}:
let
  modularize-commands = import ../../lib/modularize-commands.nix;
in
{
  imports = [
    (modularize-commands ../../commands/fuzzy-find.nix)
  ];
  module-shell.abbrs.p = "project";
  module-shell.init = ''
    project() {
      local query="$1"
      local dest="$(fuzzy-find "$PROJECT" --type d --depth 1 --query "$query")"
      if [ -d "$dest" ]; then
        cd "$dest"
        return 0
      fi
      return 1
    }
  '';
}
