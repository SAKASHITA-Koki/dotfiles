# Enable Powerlevel10k instant prompt. Should stay close to the top of ~/.config/zsh/.zshrc.
# Initialization code that may require console input (password prompts, [y/n]
# confirmations, etc.) must go above this block; everything else may go below.
if [[ -r "${XDG_CACHE_HOME:-$HOME/.cache}/p10k-instant-prompt-${(%):-%n}.zsh" ]]; then
  source "${XDG_CACHE_HOME:-$HOME/.cache}/p10k-instant-prompt-${(%):-%n}.zsh"
fi


# ------------------------------
# Load plugins
# ------------------------------

# Set directory to store zinit and plugins
ZINIT_HOME="${XDG_DATA_HOME:-${HOME}/.local/share}/zinit/zinit.git"

# Download Zinit, if it's not there yet
if [ ! -d "$ZINIT_HOME" ]; then
  mkdir -p "$(dirname $ZINIT_HOME)"
  git clone git@github.com:zdharma-continuum/zinit.git "$ZINIT_HOME"
fi

# Source/load zinit
source "${ZINIT_HOME}/zinit.zsh"

# Powerlevel10k (prompt theme)
zinit ice depth=1; zinit light romkatv/powerlevel10k

# Add in zsh plugins
zinit light zsh-users/zsh-syntax-highlighting
zinit light zsh-users/zsh-completions
zinit light zsh-users/zsh-autosuggestions
# fzf-tab is quite useful. but it's too laggy for my pc. so currently disable it.
# zinit light Aloxaf/fzf-tab
zinit light hlissner/zsh-autopair

# Add in snippets
zinit snippet OMZL::git.zsh
zinit snippet OMZP::git
zinit snippet OMZP::sudo

# Load completions
autoload -Uz compinit && compinit
zinit cdreplay -q



# To customize prompt, run `p10k configure` or edit ~/dotfiles/zsh/.p10k.zsh.
[[ ! -f ~/.config/zsh/.p10k.zsh ]] || source ~/.config/zsh/.p10k.zsh


# ------------------------------
# Key-bindings
# ------------------------------

bindkey -v
bindkey -M viins 'jj' vi-cmd-mode
# accept zsh-autosuggestions
bindkey -M viins '^h' forward-char
bindkey -M vicmd 'H' beginning-of-line
bindkey -M vicmd 'L' end-of-line


# ------------------------------
# Options
# ------------------------------

# Common
setopt auto_cd
setopt no_beep

# History
HISTSIZE=3000
SAVEHIST=$HISTSIZE
HISTDUP=erase
setopt appendhistory
setopt sharehistory
setopt hist_ignore_space
setopt hist_ignore_all_dups
setopt hist_save_no_dups
setopt hist_ignore_dups
setopt hist_find_no_dups
zshaddhistory() {
    local line="${1%%$'\n'}"
    [[ ! "$line" =~ "^(cd|ls|exit|clear|nvim)($| )" ]]
}


# ------------------------------
# Plugin configs
# ------------------------------

# Set LS_COLORS
eval "$(gdircolors "${HOME}/dotfiles/.config/zsh/.colorrc")"

# Completion styling
zstyle ':completion:*' matcher-list 'm:{a-z}={A-Za-z}'
zstyle ':completion:*' list-colors "${(s.:.)LS_COLORS}"
# for fzf-tab
# zstyle ':completion:*' menu no
zstyle ':completion:*' matcher-list 'm:{a-z}={A-Za-z}'
zstyle ':completion:*' list-colors "${LS_COLORS}"
# for fzf-tab
# zstyle ':fzf-tab:complete:cd:*' fzf-preview 'ls --color $grealpath'
# zstyle ':fzf-tab:*' fzf-flags ${(Q)${(Z:nC:)FZF_DEFAULT_OPTS}}
# zstyle ':fzf-tab:complete:__zoxide_z:*' fzf-preview 'ls --color $grealpath'


# ------------------------------
# Setup environments
# ------------------------------

# Initialize zoxide(modern replacement of `cd`)
eval "$(zoxide init zsh)"

# Integrate fzf
eval "$(fzf --zsh)"

# Initialize zabrze(abbriviation)
# [!] You should initialize zabrze after setting key-bindings.
# [!] If abbreviations fail to expand and cause unexpected line breaks,
#     there might be an issue with this configuration file.
#     You should check the syntax and ensure config file.
eval "$(zabrze init --bind-keys)"
bindkey "/" __zabrze::expand-and-self-insert


# Activate mise(environment manager)
eval "$(mise activate zsh)"
# ghcup-env(haskell)
[ -f "${HOME}/.local/share/ghcup/env" ] && source "${HOME}/.local/share/ghcup/env"


# ------------------------------
# Functions
# ------------------------------


function _interactive_select_dir() {
  local base_dir="${1:-.}"
  base_dir="${base_dir%/}"
  local directories=$(fd "${base_dir}" --type d --max-depth ${3:-1} --follow | grep -Ev "/\.")
  local directory_names=$(echo "${directories}" | sed "s/^\.\///" | sed "s|^${base_dir}\/||")
  local selected_dir
  selected_dir=$(echo "${directory_names}" | fzf -0 -1 -q "$2" --preview "if [ -d '${base_dir}/{}' ]; then; exa -T --color=always --icons --git-ignore -L 2'${base_dir}/{}'; fi;")
  if [ -z "${selected_dir}" ]; then
    return 1
  elif [ -d "${base_dir}/${selected_dir}" ]; then
    echo "${base_dir}/${selected_dir}"
    return 0
  else
    echo "No directory selected" >&2
    return 1
  fi
}


function _interactive_cd() {
  local base_dir="${1:-.}"
  base_dir="${base_dir%/}"
  local directories=$(find "${base_dir}" -type d -maxdepth ${3:-1} | tail -n +2)
  # local directories=$(find "${base_dir}" -type d -maxdepth ${3:-1} | tail -n +2 | grep -Ev "/\.")
  local directory_names=$(echo "${directories}" | sed "s/^\.\///" | sed "s|^${base_dir}\/||")
  local selected_dir
  selected_dir=$(echo "${directory_names}" | fzf -0 -1 -q "$2" --preview "if [ -d '${base_dir}/{}' ]; then; exa -T --color=always --icons --git-ignore -L 2 '${base_dir}/{}'; fi;")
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
    return $?
  elif [ "$1" = "~" ]; then
    _interactive_cd "$HOME/" "" $depth
    return $?
  else
    local base_dir="${1%/}"
    base_dir="${1:-.}"
    _interactive_cd "${base_dir}" "" $depth
    return $?
  fi
}
alias zdd='zd ~'


function project() {
  local project_dir="$HOME/Projects/"
  if [ -z "$1" ]; then
    _interactive_cd "$project_dir"
    return $?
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
      local candidate="$(find "$project_dir" -type d -maxdepth 1 | fzf -f "$1" | head -n 1)"
      if [ -d "$candidate" ]; then
        cd "$candidate"
        return 0
     else
        echo "no project matched" >&2
        return 1
      fi
    fi
  fi
}

function project_edit() {
  project "$1" && $EDITOR
  return $?
}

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

function fuzzy_find() {
  local base_dir="${1:-.}"
  base_dir="${base_dir%/}"
  local files=$(find "${1:-.}" -not -path '*/.*' -maxdepth "${2:-3}" -print 2>/dev/null | tail -n +2 | sed "s/^\.\///" | sed "s|^${base_dir}\/||")
  local selected="$(echo $files | fzf +m --preview "if [ -f ${base_dir}/{} ]; then; bat --color=always ${base_dir}/{}; elif [ -d {} ]; then; ls ${base_dir}/{}; else; echo 'preview unavailable'; fi;")"
  if [ -e "${selected}" ]; then
    if [ -t 1 ]; then
      echo "${base_dir}/${selected}"
    else
      printf "%s" "${base_dir}/${selected}"
    fi
    return 0
  else;
    return 1
  fi
}

function live_grep() {
  local rg_prefix="rg --column --line-number --no-heading --color=always --smart-case "
  fzf --bind "start:reload:${rg_prefix} {q} || true" \
      --bind "change:reload:${rg_prefix} {q} || true" \
      --ansi --phony --query "${1}" \
      --preview 'if [ -n "$(echo {q} | sed "s/^ *//"| sed "s/ *$//")" ]; then; bat --color=always --line-range=$(( ($(echo {} | cut -f 2 -d :) - 5) > 0 ? ($(echo {} | cut -f 2 -d :) - 5) : 0 )): -H $(echo {} | cut -f 2 -d :)  $(echo {} | cut -f 1 -d :); else; bat --color=always $(echo {} | cut -f 1 -d :); fi' | cut -f 1 -d ":"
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
  _interactive_cd "${HOME}/dotfiles/.config/" "$1" 1
  return $?
}

function dot_edit() {
  dot "$1" && $EDITOR
}


function queried_navi() {
  if [ $# -eq 0 ]; then
    navi
  else
    local query
    read -r query <<< "$*"
    navi -q "$query"
  fi
}

function navi_print() {
  if [ $# -eq 0 ]; then
    navi --print
  else
    local query
    read -r query <<< "$*"
    navi -q "$query" --print
  fi
}


function ___is_under_git() {
  if ! git rev-parse --is-inside-work-tree >/dev/null 2>&1; then
    echo "This directory is not under Git version control." >&2
    return 1
  fi
  return 0
}


function switch() {
  if ! ___is_under_git; then
    return 1
  fi
  local branches="$(git branch --list | grep -v '^\*' | sed 's/^ *//')"
  if [ $# -eq 0 ]; then
    local result
    result="$(echo "$branches" | fzf --print-query --preview='git show {} | delta')"
    if [ $? -eq 0 ]; then
      local branch="$(echo "$result" | tail -n +2)"
      git switch "$branch"
      return $?
    else
      local branch="$(echo "$result" | head -n 1)"
      if [ -n "$branch" ]; then
        git switch -c "$branch"
        return $?
      else
        return 1
      fi
    fi
  else
    local result
    result="$(echo "$branches" | fzf -0 -1 -q "$*" --print-query)"
    if [ $? -eq 0 ]; then
      local branch="$(echo "$result" | tail -n +2)"
      git switch "$branch"
      return $?
    else
      local branch="$(echo "$result" | head -n 1)"
      if [ -n "$branch" ]; then
        git switch -c "$branch"
        return $?
      else
        return 1
      fi
    fi
  fi
}


function stash() {
  if ! ___is_under_git; then
    return 1
  fi

  local delimiter="	"
  local push_prefix="Push"
  local pop_prefix="Pop"
  local stash_list=$(git stash list --pretty=format:"${pop_prefix}${delimiter}%gd")
  local choices=$(echo -e "${push_prefix}\n$stash_list")
  local selected=$(echo "$choices" | fzf --header="Choose '$push_prefix' to stash changes or select a stash to pop" --preview="if [[ {1} =~ ^${pop_prefix} ]]; then git stash show -p {2} --color=always | delta; else git diff --color=always | delta; fi" --delimiter="${delimiter}")

  if [[ "$selected" =~ "^$push_prefix" ]]; then
    git stash push -u
  elif [[ "$selected" =~ "^$pop_prefix" ]]; then
    local stash_id=$(echo "$selected" | cut -d"${delimiter}" -f 2)
    git stash pop "$stash_id"
  else
    echo "No valid selection made." >&2
  fi
}


function push() {
  if ! ___is_under_git; then
    return 1
  fi

  local current_branch
  current_branch="$(git rev-parse --abbrev-ref HEAD)"
  local remote="${1:-origin}"
  local remote_branch="${2:-$current_branch}"

  local remote_branch_exists
  git branch -r | grep -q "${remote}/${remote_branch}"
  remote_branch_exists=$?

  local unpushed_commits
  if [ $remote_branch_exists -eq 0 ]; then
    unpushed_commits="$(git log "$remote/$remote_branch..HEAD" --pretty=format:%s --not --remotes 2>/dev/null)"
  else
    unpushed_commits="$(git log "${current_branch}" --pretty=format:%s --not --remotes 2>/dev/null)"
  fi

  if echo "$unpushed_commits" | grep -Ei '^squash' >/dev/null; then
    echo -e "\e[31mError: There are unpushed commits that start with 'squash'.\e[0m"
    echo -e "\e[31mPlease fix them before pushing again.\e[0m"
    return 1
  else
    if [ $remote_branch_exists -eq 0 ]; then
      git push "$remote" "$remote_branch"
      return $?
    else
      git push -u "$remote" "$remote_branch"
      return $?
    fi
  fi
}

function merge() {
  if ! ___is_under_git; then
    return 1
  fi
  git fetch --all
  local current_branch="$(git rev-parse --abbrev-ref HEAD)"
  local local_branches="$(git branch | grep -v '^*' | sed 's/ *//')"
  local remote_branches="$(git branch -r | grep -v '\->' | sed 's/ *//')"
  local branches="${local_branches}\n${remote_branches}"

  local current_tracking_branches="$(echo "${remote_branches}" | grep "${current_branch}$")"
  if [[ -n "${current_tracking_branches}" ]]; then
    for current_tracking_branches in $(echo "${current_tracking_branches}"); do
      local behind_count=$(git rev-list --left-only --count $current_branch..$current_tracking_branches)
      if [[ $behind_count -gt 0 ]]; then
        echo -e "\e[31mError: Merge aborted. Your local branch is ${behind_count} commits behind the remote branch.\e[0m" >&2
        echo -e "\e[31mRun 'git pull' to update before attempting merge."
        return 1
      fi
    done
  fi

  target_branch="$(echo "$branches" | fzf -1 -q "$1")"
  if [[ $? -ne 0 ]]; then
    echo -e "\e[31mMerge aborted.\e[0m"
    return 1
  fi
  local target_tracking_branches="$(echo "${remote_branches}" | grep "${target_branch}$")"
  if [[ -n "$target_tracking_branches" ]]; then
    for target_tracking_branch in $(echo "${target_tracking_branches}"); do
      local behind_count=$(git rev-list --left-only --count $target_branch..$target_tracking_branch)
      if [[ $behind_count -gt 0 ]]; then
        echo -e "\e[31mError: Merge aborted. Your local branch ${target_branch} is ${behind_count} commits behind the remote branch ${target_tracking_branch}.\e[0m"
        echo -e "\e[31mRun 'git pull' on ${target_branch} to update before attempting merge."
        return 1
      fi
    done
  fi

  git merge "$target_branch"
  return $?
}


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



__ls() {
    if [[ -t 1 ]]; then
        exa --icons "$@"
    else
        command ls "$@"
    fi
}
alias ls='__ls'


# ------------------------------
# Widget
# ------------------------------


function interactive_cd_widget() {
  local selected_dir
  local result
  selected_dir="$(_interactive_select_dir ./ "" 1)"
  result=$?
  if [ $result -eq 0 -a -d "${selected_dir}" ]; then
    BUFFER="cd ${selected_dir}"
    zle accept-line
  fi
  zle reset-prompt
}
zle -N interactive_cd_widget
bindkey '^j' interactive_cd_widget


function navi_widget() {
  BUFFER="navi"
  zle accept-line
}
zle -N navi_widget
bindkey '^k' navi_widget


function nvim_widget() {
  BUFFER="nvim"
  zle accept-line
}
zle -N nvim_widget
bindkey '^n' nvim_widget


function project_edit_widget() {
  local selected_dir="$(_interactive_select_dir "${HOME}/Projects/" "" 1)"
  if [ -d "${selected_dir}" ]; then
    BUFFER="cd ${selected_dir} && nvim"
    zle accept-line
  fi
  zle reset-prompt
}
zle -N project_edit_widget
bindkey '^p' project_edit_widget


# ------------------------------
# Aliases
# ------------------------------

alias tm='tmux'
alias cd='z'
alias zz='zi'

alias now="date '+%Y%m%d%H%M%S'"
alias today="date '+%Y%m%d'"

