{
  config,
  pkgs,
  lib,
  ...
}:
let
  c = config.theme.colors;
in
{
  home.packages = [ pkgs.lazygit ];
  imports = [
    ./git.nix
    ./delta.nix
  ];
  xdg.configFile."lazygit/config.yml".text = lib.generators.toYAML { } {
    git.pagers = [
      {
        pager = "delta --dark --paging=never";
        colorArg = "always";
      }
    ];
    # Old version support
    git.paging = {
      pager = "delta --dark --paging=never";
      colorArg = "always";
    };
    git.overrideGpg = true;
    gui = {
      border = "single";
      sidePanelWidth = 0.35;
      mainPanelSplitMode = "horizontal";
      expandFocusedSidePanel = false;
      useHunkModeInStagingView = true;
      theme = {
        activeBorderColor = [ "white" "bold" ];
        inactiveBorderColor = [ c.bright.black ];
        selectedLineBgColor = [ c.normal.black ];
        optionsTextColor = [ c.bright.black ];
      };
      authorColors."*" = c.bright.black;
      commitHashLength = 6;
      commitAuthorShortLength = 0;
      spinner.frames = [ "⠋" "⠙" "⠹" "⠸" "⠼" "⠴" "⠦" "⠧" "⠇" "⠏" ];
    };
  };
}
