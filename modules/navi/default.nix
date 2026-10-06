{
  pkgs,
  lib,
  config,
  ...
}:
let
  c = config.colors;
  crosstermColor = color:
    let
      table = {
        "red" = "dark_red";
        "green" = "dark_green";
        "yellow" = "dark_yellow";
        "blue" = "dark_blue";
        "magenta" = "dark_magenta";
        "cyan" = "dark_cyan";
        "white" = "grey";
      };
    in
    table."${color.name}" or color.name;
in
{
  imports = [
    ../fzf.nix
    ./ssh.nix
    ./nix.nix
  ];
  config = {
    home.packages = [ pkgs.navi ];
    module-shell.init = ''
      export NAVI_CONFIG="${config.xdg.configHome}/navi/config.yaml"
    '';
    xdg.configFile = {
      "navi/config.yaml".text = lib.generators.toYAML { } {
        style = {
          tag.color = crosstermColor c.primary.fg;
          tag.width_percentage = 3;
          tag.min_width = 10;
          comment.color = crosstermColor c.normal.fg;
          comment.width_percentage = 42;
          comment.min_width = 45;
          snippet.color = crosstermColor c.disabled.fg;
          snippet.width_percentage = 55;
        };
        finder = {
          command = "fzf";
          overrides = "--with-nth 2,1,3";
          overrides_var = "--no-select-1";
        };
        cheats.paths = [ "${config.xdg.configHome}/${config.module-navi.cheat-dir}" ];
        shell.command = "${config.module-shell.path}";
      };
    } // (
      lib.mapAttrs' (name: text: {
        name = "${config.module-navi.cheat-dir}/${name}.cheat";
        value = { inherit text; };
      }) config.module-navi.cheats
    );
  };
}
