{
  pkgs,
  ...
}:
{
  home.packages = [
    pkgs.fzf
  ];
  shared.shell-init = ''
    export FZF_DEFAULT_OPTS="
      --color='
          hl:green,hl+:green,bg+:#272c42,
          gutter:#161821,header:#616E88,info:#242940,
          pointer:magenta,marker:magenta'
      --cycle
      --border=sharp
      --height=75%
      --layout=reverse
      --bind ctrl-a:toggle-all,ctrl-d:deselect-all,pgdn:preview-down,pgup:preview-up"
  '';
}
