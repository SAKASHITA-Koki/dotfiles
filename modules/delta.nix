{
  config,
  pkgs,
  ...
}:
let
  path = "${pkgs.delta}/bin/delta";
  c = config.colors;
in
{
  home.packages = [ pkgs.delta ];
  module-git.extra = {
    core.pager = path;
    interactive.diffFilter = "${path} --color-only";
    delta = {
      file-style = "normal";
      file-decoration-style = "${c.normal.border} box";
      hunk-header-style = "omit";
      hunk-header-decoration-style = "omit";
      minus-style = "${c.negative.fg} normal";
      minus-non-emph-style = "${c.negative.fg} normal";
      minus-emph-style = "${c.negative.fg} bold";
      minus-empty-line-marker-style = "${c.normal.bg} normal";
      zero-style = "${c.normal.fg (-5)} normal";
      plus-style = "${c.positive.fg} normal";
      plus-non-emph-style = "${c.positive.fg} normal";
      plus-emph-style = "${c.positive.fg} bold";
      plus-empty-line-marker-style = "${c.normal.bg} normal";
      navigate = true;
      line-numbers = true;
      line-numbers-left-style = "${c.normal.fg (-5)}";
      line-numbers-right-style = "${c.normal.fg (-5)}";
      line-numbers-left-format = "{nm:^4} │";
      line-numbers-right-format = "{np:^4} │ ";
      line-numbers-minus-style = "${c.negative.fg}";
      line-numbers-plus-style = "${c.positive.fg}";
      line-numbers-zero-style = "${c.normal.fg (-5)}";
      inspect-raw-lines = true;
      file-added-label = " added:";
      file-modified-label = " modified:";
      file-removed-label = " removed:";
      file-renamed-label = " renamed:";
    };
  };
}
