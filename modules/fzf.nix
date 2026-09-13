{
  config,
  pkgs,
  ...
}:
let
  c = config.theme.colors;
in
{
  home.packages = [
    pkgs.fzf
  ];
  shared.shell-init = ''
    export FZF_DEFAULT_OPTS="
      --color='
          hl:green,hl+:green,bg+:${c.normal.black},border:${c.bright.black},
          gutter:${c.background},header:${c.normal.blue},info:${c.bright.black},
          pointer:magenta,marker:magenta'
      --cycle
      --border=sharp
      --height=75%
      --layout=reverse
      --bind ctrl-a:toggle-all,ctrl-d:deselect-all,pgdn:preview-down,pgup:preview-up"
  '';
}
