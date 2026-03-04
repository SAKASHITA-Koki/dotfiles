{
  pkgs,
  ...
}:
let
  path = "${pkgs.delta}/bin/delta";
in
{
  home.packages = [ pkgs.delta ];
  programs.git.extraConfig = {
    core.pager = path;
    interactive.diffFilter = "${path} --color-only";
    delta = {
      file-style = "normal";
      file-decoration-style = "008 box";
      hunk-header-style = "omit";
      hunk-header-decoration-style = "omit";
      minus-style = "red";
      minus-non-emph-style = "red";
      minus-emph-style = "red bold ul";
      minus-empty-line-marker-style = "#3f0001 normal";
      zero-style = "008 normal";
      plus-style = "green";
      plus-non-emph-style = "green";
      plus-emph-style = "green bold ul";
      plus-empty-line-marker-style = "#002800 normal";
      navigate = true;
      line-numbers = true;
      line-numbers-left-style = "008";
      line-numbers-right-style = "008";
      line-numbers-left-format = "{nm:^4} │";
      line-numbers-right-format = "{np:^4} │ ";
      line-numbers-minus-style = "red";
      line-numbers-plus-style = "green";
      line-numbers-zero-style = "008";
      inspect-raw-lines = true;
      file-added-label = " added:";
      file-modified-label = " modified:";
      file-removed-label = " removed:";
      file-renamed-label = " renamed:";
    };
  };
}
