inputs:
{
  shared.shell-init = ''
    nvim-widget() {
      BUFFER="nvim"
      zle accept-line
    }
    zle -N nvim-widget
    bindkey '^n' nvim-widget
  '';
}
