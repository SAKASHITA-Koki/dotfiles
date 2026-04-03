{
  pkgs,
  local-lib,
  ...
}:
{
  imports = [
    (local-lib.modularize-commands ../../commands/fuzzy-find.nix)
  ];
  shared.abbrs.p = "project";
  shared.shell-init = ''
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
