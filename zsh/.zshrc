bindkey -v

function git_branch_name()
{
  branch=$(git symbolic-ref HEAD 2> /dev/null | awk 'BEGIN{FS="/"} {print $NF}')
  if [[ $branch == "" ]];
  then
    :
  else
    echo ' %F{008}-  '$branch'%f'
  fi
}

setopt prompt_subst
export PROMPT='
%F{blue}%~%f$(git_branch_name)
%F{magenta}⏵%f '
# export PROMPT='
# %F{blue}%~%f
# %F{magenta}⏵%f '

eval "$(sheldon source)"
