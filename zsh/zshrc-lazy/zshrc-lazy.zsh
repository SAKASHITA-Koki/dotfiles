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


function _fuzzy_cd() {
  TARGET="${2:-./}"
  cd "${TARGET%/}/$(find "$TARGET" -type d -maxdepth ${1:-3} -print 2>/dev/null | tail -n +2 | grep -v "/\." | sed "s|${TARGET}/||" | fzf +m --preview="ls ${TARGET%/}/{}")"
}

# fuzzy cd
function zd() {
  DEPTH=3
  if [ "$2" = "/" ]; then
    _fuzzy_cd $DEPTH "/"
  elif [ "$2" = "~" ]; then
    _fuzzy_cd $DEPTH "$HOME/"
  else
    _fuzzy_cd $DEPTH "${2%/}"
  fi
}
alias zdd='zd ~'


function pr() {
  PROJECTDIR="$HOME/Projects/"
  if [ -z "$1" ]; then
    _fuzzy_cd 1 "$PROJECTDIR"
    return 0
  else
    PROJECTPATH="$HOME/Projects/$1"
    if [ -e "$PROJECTPATH" ]; then
      if [ -d "$PROJECTPATH" ]; then
        cd "$PROJECTPATH"
        return 0
      else
        echo "$1 is not a directory" >&2
        return 1
      fi
    else
      CANDIDATE="$(ls "$PROJECTDIR" | fzf -f "$1" | head -n 1)"
      if [ ! -z "$CANDIDATE" ]; then
        CANDIDATEPATH="${PROJECTDIR}${CANDIDATE}"
        if [ -d "$CANDIDATEPATH" ]; then
          cd "$CANDIDATEPATH"
          return 0
        else
          echo "$CANDIDATE is not a directory" >&2
          return 1
        fi
     else
        echo "no such project exists"
        return 1
      fi
    fi
  fi
}
alias prj='pr'

function mkprj() {
  PROJECTDIR="$HOME/Projects/"
  if [ -z "$1" ]; then
    echo "project name required" >&2
    return 1
  else
    PROJECTPATH="${PROJECTDIR}$1"
    if [ -e "$PROJECTPATH" ]; then
      echo "given project already exists" >&2
      return 1
    else
      mkdir "$PROJECTPATH"
      ln -s "$PROJECTPATH" "$HOME/Desktop/$1"
      cd "$PROJECTPATH"
      return 0
    fi
  fi
}


function fuzzy_find() {
  echo "$(find ${2:-.} -not -path '*/.*' -maxdepth $1 -print 2>/dev/null | fzf -m --preview 'if [ -f {} ]; then bat --color=always "$(echo {} | cut -f 1 -d ":")"; elif [ -d {} ]; then ls {}; else echo "preview unavailable"; fi;')"
}
function ffd() {
  fuzzy_find "${1:-3}" "$2"
}


function live_grep() {
  INITIAL_QUERY=""
  RG_PREFIX="rg --column --line-number --no-heading --color=always --smart-case "
  fzf --bind "change:reload:$RG_PREFIX {q} || true" \
      --ansi --phony --query "$INITIAL_QUERY" \
      --preview 'bat --color=always `echo {} | cut -f 1 -d ":"`' \
  | cut -f 1 -d ":"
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


alias dot='cd "${HOME}/dotfiles/" && $EDITOR'
alias dotnvim='cd "${HOME}/dotfiles/nvim/" && $EDITOR'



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

