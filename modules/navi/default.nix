{
  pkgs,
  lib,
  config,
  ...
}:
{
  options.modules.navi = {
    cheat-dir = lib.mkOption {
      type = lib.types.str;
      default = "navi/cheats";
    };
    cheats = lib.mkOption {
      type = lib.types.attrsOf lib.types.lines;
      default = {};
    };
  };
  imports = [
    ../fzf.nix
    ./ssh.nix
  ];
  config = {
    home.packages = [ pkgs.navi ];
    shared.shell-init = ''
      export NAVI_CONFIG="${config.xdg.configHome}/navi/config.yaml"
      # export NAVI_PATH="${config.xdg.configHome}/navi/cheats"
    '';
    xdg.configFile = {
      "navi/config.yaml".text = lib.generators.toYAML { } {
        style = {
          tag.color = "blue";
          tag.width_percentage = 3;
          tag.min_width = 10;
          comment.color = "white";
          comment.width_percentage = 42;
          comment.min_width = 45;
          snippet.color = "dark_grey";
          snippet.width_percentage = 55;
        };
        finder = {
          command = "fzf";
          overrides = "--with-nth 2,1,3";
          overrides_var = "--no-select-1";
        };
        cheats.paths = [ "${config.xdg.configHome}/${config.modules.navi.cheat-dir}" ];
        shell.command = "${config.shared.shell}";
      };
    } // (
      lib.mapAttrs' (name: text: {
        name = "${config.modules.navi.cheat-dir}/${name}.cheat";
        value = { inherit text; };
      }) config.modules.navi.cheats
    );
  };
}
