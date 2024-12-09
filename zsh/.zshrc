bindkey -v

function git_branch() {
  local branch=$(git rev-parse --abbrev-ref HEAD 2>/dev/null)
  if [[ $branch == "" ]]; then
    :
  elif [[ $branch == "HEAD" ]]; then
    local commit=$(git rev-parse --short HEAD 2>/dev/null)
    echo " %F{008}- %F{red}󱓌 ${commit}[DETATCHED HEAD]%f"
  # elif git status --porcelain 2>/dev/null | grep -qE '^(UU|AA|DD)'; then
  #   echo " %F{008}- %F{red}󱓌 ${branch}[CONFLICT]%f"
  else
    echo " %F{008}-  ${branch}%f"
  fi
}

setopt prompt_subst
export PROMPT='
%F{blue}%~%f$(git_branch)
%F{magenta}⏵%f '

eval "$(sheldon source)"
