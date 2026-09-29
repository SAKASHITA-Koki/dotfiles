{
  config,
  pkgs,
  lib,
  ...
}:
let
  c = config.colors;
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
        activeBorderColor = [ "${c.focus.border}" "bold" ];
        inactiveBorderColor = [ c.normal.border ];
        selectedLineBgColor = [ c.selected.bg ];
        optionsTextColor = [ c.disabled.fg ];
      };
      authorColors."*" = c.disabled.fg;
      commitHashLength = 6;
      commitAuthorShortLength = 0;
      spinner.frames = [ "⠋" "⠙" "⠹" "⠸" "⠼" "⠴" "⠦" "⠧" "⠇" "⠏" ];
    };
  };
}
