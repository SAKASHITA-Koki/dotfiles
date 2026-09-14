{
  pkgs,
  ...
}:
{
  imports = [
    ./project.nix
  ];
  module-shell.abbrs = {
    pe = "project-edit";
  };
  module-shell.init = ''
    project-edit() {
      project "$1" && $EDITOR
    }
  '';
}
