{
  config,
  pkgs,
  ...
}:
let
  path = "${pkgs.delta}/bin/delta";
  c = config.theme.colors;
in
{
  home.packages = [ pkgs.delta ];
  programs.git.extraConfig = {
    core.pager = path;
    interactive.diffFilter = "${path} --color-only";
    delta = {
      file-style = "normal";
      file-decoration-style = "${c.bright.black} box";
      hunk-header-style = "omit";
      hunk-header-decoration-style = "omit";
      minus-style = "${c.normal.red} normal";
      minus-non-emph-style = "${c.normal.red} normal";
      minus-emph-style = "${c.normal.red} bold";
      minus-empty-line-marker-style = "${c.background} normal";
      zero-style = "${c.bright.black} normal";
      plus-style = "${c.normal.green} normal";
      plus-non-emph-style = "${c.normal.green} normal";
      plus-emph-style = "${c.normal.green} bold";
      plus-empty-line-marker-style = "${c.background} normal";
      navigate = true;
      line-numbers = true;
      line-numbers-left-style = "${c.bright.black}";
      line-numbers-right-style = "${c.bright.black}";
      line-numbers-left-format = "{nm:^4} │";
      line-numbers-right-format = "{np:^4} │ ";
      line-numbers-minus-style = "${c.normal.red}";
      line-numbers-plus-style = "${c.normal.green}";
      line-numbers-zero-style = "${c.bright.black}";
      inspect-raw-lines = true;
      file-added-label = " added:";
      file-modified-label = " modified:";
      file-removed-label = " removed:";
      file-renamed-label = " renamed:";
    };
  };
}
