{
  pkgs,
  lib,
  ...
}:
{
  home.packages = [ pkgs.lazygit ];
  imports = [
    ./git.nix
    ./delta.nix
  ];
  xdg.configFile."lazygit/config.yml".text = lib.generators.toYAML { } {
    git.pagers = [
      {
        colorArg = "always";
        pager = "delta --paging=never";
      }
    ];
    git.overrideGpg = true;
    gui = {
      border = "single";
      sidePanelWidth = 0.35;
      mainPanelSplitMode = "horizontal";
      expandFocusedSidePanel = false;
      useHunkModeInStagingView = true;
      theme = {
        activeBorderColor = [ "white" "bold" ];
        inactiveBorderColor = [ "#6b7089" ];
        selectedLineBgColor = [ "#1e2132" ];
        optionsTextColor = [ "#6b7089" ];
      };
      authorColors."*" = "#6b7089";
      commitHashLength = 6;
      commitAuthorShortLength = 0;
      spinner.frames = [ "⠋" "⠙" "⠹" "⠸" "⠼" "⠴" "⠦" "⠧" "⠇" "⠏" ];
    };
  };
}
