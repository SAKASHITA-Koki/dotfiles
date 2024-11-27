# ------------------------------
# Inits
# ------------------------------

eval "$(rtx activate zsh)"
eval "$(zabrze init --bind-keys)"
eval "$(zoxide init zsh)"

# ------------------------------
# Options
# ------------------------------

setopt auto_cd
setopt no_beep

# ------------------------------
# Environments
# ------------------------------


export GPG_TTY=$(tty)
export EDITOR=nvim
export OPENER=open
export FZF_DEFAULT_OPTS=" \
  --color='hl:green,hl+:green,bg+:#272c42,gutter:#161821,header:#616E88,info:#242940,pointer:magenta,marker:magenta' \
  --cycle \
  --border=rounded \
  --height=75% \
  --layout=reverse "

# ghcup-env
[ -f "${HOME}/.local/share/ghcup/env" ] && source "${HOME}/.local/share/ghcup/env"

# ------------------------------
# Functions
# ------------------------------


function _interactive_cd() {
  local base_dir="${1:-.}"
  base_dir="${base_dir%/}"
  local directories=$(find "${base_dir}" -type d -maxdepth ${3:-1} | tail -n +2 | grep -Ev "/\.")
  local directory_names=$(echo "${directories}" | sed "s/^\.\///" | sed "s|^${base_dir}\/||")
  local selected_dir
  selected_dir=$(echo "${directory_names}" | fzf -0 -1 -q "$2" --preview "if [ -d '${base_dir}/{}' ]; then; if [ -d '${base_dir}/{}/.git' ]; then; git -C '${base_dir}/{}' log --pretty=format:'%h %<(60,trunc)%s [%ad] %<(10,trunc)%an' --date=short; else; ls '${base_dir}/{}'; fi; fi;")
  if [ -z "${selected_dir}" ]; then
    return 1
  elif [ -d "${base_dir}/${selected_dir}" ]; then
    cd "${base_dir}/${selected_dir}"
    return 0
  else
    echo "No directory selected" >&2
    return 1
  fi
}

# fuzzy cd
function zd() {
  local depth=3
  if [ "$1" = "/" ]; then
    _interactive_cd "/" "" $depth
  elif [ "$1" = "~" ]; then
    _interactive_cd "$HOME/" "" $depth
  else
    local base_dir="${1%/}"
    base_dir="${1:-.}"
    _interactive_cd "${base_dir}" "" $depth
  fi
}
alias zdd='zd ~'


function project() {
  local project_dir="$HOME/Projects/"
  if [ -z "$1" ]; then
    _interactive_cd "$project_dir"
    return 0
  else
    local project_path="$HOME/Projects/$1"
    if [ -e "$project_path" ]; then
      if [ -d "$project_path" ]; then
        cd "$project_path"
        return 0
      else
        echo "$1 is not a directory" >&2
        return 1
      fi
    else
      local candidate="$(ls "$project_dir" | fzf -f "$1" | head -n 1)"
      if [ ! -z "$candidate" ]; then
        local candidate_path="${project_dir}${candidate}"
        if [ -d "$candidate_path" ]; then
          cd "$candidate_path"
          return 0
        else
          echo "$candidate is not a directory" >&2
          return 1
        fi
     else
        echo "no such project exists"
        return 1
      fi
    fi
  fi
}
alias prj="project"
alias pr="project"
alias p="project"

function project_edit() {
  project && $EDITOR
}
alias pre="project_edit"
alias pe="project_edit"

function make_project() {
  local project_dir="$HOME/Projects/"
  if [ -z "$1" ]; then
    echo "project name required" >&2
    return 1
  else
    local project_path="${project_dir}$1"
    if [ -e "$project_path" ]; then
      echo "given project already exists" >&2
      return 1
    else
      mkdir "$project_path"
      ln -s "$project_path" "$HOME/Desktop/$1"
      cd "$project_path"
      return 0
    fi
  fi
}
alias mkprj="make_project"
alias mkpr="make_project"
alias mkp="make_project"
alias mp="make_project"


function fuzzy_find() {
  local base_dir="${1:-.}"
  base_dir="${base_dir%/}"
  local files=$(find "${1:-.}" -not -path '*/.*' -maxdepth "${2:-3}" -print 2>/dev/null | tail -n +2 | sed "s/^\.\///" | sed "s|^${base_dir}\/||")
  local selected="$(echo $files | fzf +m --preview "if [ -f ${base_dir}/{} ]; then; bat --color=always ${base_dir}/{}; elif [ -d {} ]; then; ls ${base_dir}/{}; else; echo 'preview unavailable'; fi;")"
  if [ -e "${selected}" ]; then
    echo "${base_dir}/${selected}"
    return 0
  else;
    return 1
  fi
}
alias ffd="fuzzy_find"


function live_grep() {
  local rg_prefix="rg --column --line-number --no-heading --color=always --smart-case "
  fzf --bind "change:reload:${rg_prefix} {q} || true" \
      --ansi --phony --query "${1}" \
      --preview 'if [ -n "$(echo {q} | sed "s/^ *//"| sed "s/ *$//")" ]; then; bat --color=always --line-range=$(( ($(echo {} | cut -f 2 -d :) - 5) > 0 ? ($(echo {} | cut -f 2 -d :) - 5) : 0 )): -H $(echo {} | cut -f 2 -d :)  $(echo {} | cut -f 1 -d :); else; bat --color=always $(echo {} | cut -f 1 -d :); fi' | cut -f 1 -d ":"
}
alias frg="live_grep"



alias fzc="git branch --list | cut -c 3- | fzf --preview 'git log -1 --pretty=\"[%cd]%n%n%s%n%b%n%b\" --date=format:\"%Y-%m-%d\" {}; echo \"--------------------------------------------------\"; echo ""; git log --skip=1 --pretty=\"[%cd] %s\" --date=format:\"%Y-%m-%d\" {}' | xargs git checkout"

function branch() {
  local ___cbr
  ___cbr=$(git branch --show-current)
  local ___brs
  ___brs=$(git branch --list | cut -c 3-)
  local ___preview
  ___preview='git log -1 --pretty="[%cd]%n%n%s%n%b" --date=format:"%Y-%m-%d" {}; echo "--------------------------------------------------"; echo ""; git log --skip=1 --pretty="[%cd] %s" --date=format:"%Y-%m-%d" {}'
  local ___br
  ___br=$(echo $___brs | fzf --preview $___preview --no-multi --header="Current: ${___cbr}") && git switch $___br
}



# print color list (useful for prompt customization)
function colorlist() {
  for color in {000..015}; do
    print -nP "%F{$color}$color %f"
  done
  printf "\n"
  for color in {016..255}; do
    print -nP "%F{$color}$color %f"
    if [ $(($((color-16))%6)) -eq 5 ]; then
      printf "\n"
    fi
  done
}


function dot() {
  _interactive_cd "${HOME}/dotfiles/" "$1" 1
}
alias d="dot"

function dot_edit() {
  dot && $EDITOR
}
alias dote="dot_edit"
alias dte="dot_edit"
alias de="dot_edit"



# dispatch notification on mac
if [[ "${OSTYPE}" == "darwin"* ]]; then
  function _notify() {
    local title="${1-Terminal}"
    local body="${2-Done!}"
    osascript -e "display notification \"${body}\" with title \"${title}\""
  }
  alias notify=_notify
  alias ntf=_notify
fi



# filter unnecessary history
zshaddhistory() {
    local line="${1%%$'\n'}"
    [[ ! "$line" =~ "^(cd|ls|exit|clear|nvim)($| )" ]]
}



# ------------------------------
# Aliases
# ------------------------------

alias tm='tmux'
# alias cat='bat'
alias ls='exa'
# alias find='fd'
# alias grep='rg'
alias cd='z'
alias zz='zi'

alias pass="cat ${HOME}/.pass | fzf | cut -d ',' -f 4- | pbcopy"
alias now="date '+%Y%m%d%H%M%S'"
alias today="date '+%Y%m%d'"


# ------------------------------
# Variables
# ------------------------------

export mail='59007706+SAKASHITA-Koki@users.noreply.github.com'

