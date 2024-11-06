bindkey -v
export PROMPT='
%F{blue}%~%f
%F{magenta}⏵%f '
export GPG_TTY=$(tty)
eval "$(sheldon source)"

