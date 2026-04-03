{
  pkgs,
  ...
}:
{
  imports = [
    ./project.nix
  ];
  shared.abbrs = {
    pe = "project-edit";
  };
  shared.shell-init = ''
    project-edit() {
      project "$1" && $EDITOR
    }
  '';
}
