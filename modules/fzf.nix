{
  config,
  pkgs,
  ...
}:
let
  c = config.colors;
in
{
  home.packages = [
    pkgs.fzf
  ];
  module-shell.init = ''
    export FZF_DEFAULT_OPTS="
      --color='
          hl:${c.secondary.fg},hl+:${c.secondary.fg},bg+:${c.selected.bg},border:${c.normal.border},
          gutter:${c.normal.bg},header:${c.primary.fg},info:${c.disabled.fg},
          pointer:${c.primary.fg},marker:${c.primary.fg}'
      --cycle
      --border=sharp
      --height=75%
      --layout=reverse
      --bind ctrl-a:toggle-all,ctrl-d:deselect-all,pgdn:preview-down,pgup:preview-up"
  '';
}
