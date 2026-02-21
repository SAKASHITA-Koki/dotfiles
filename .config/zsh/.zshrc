# Enable Powerlevel10k instant prompt. Should stay close to the top of ~/.config/zsh/.zshrc.
# Initialization code that may require console input (password prompts, [y/n]
# confirmations, etc.) must go above this block; everything else may go below.
# if [[ -r "${XDG_CACHE_HOME:-$HOME/.cache}/p10k-instant-prompt-${(%):-%n}.zsh" ]]; then
#   source "${XDG_CACHE_HOME:-$HOME/.cache}/p10k-instant-prompt-${(%):-%n}.zsh"
# fi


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
# zinit ice depth=1; zinit light romkatv/powerlevel10k

PROMPT_COLOR_SUCCESS='magenta'
PROMPT_COLOR_FAIL='red'
PROMPT_COLOR_PATH='blue'

FIRST_PROMPT=1

precmd() {
  local exit_status=$?
  local symbol_color=$PROMPT_COLOR_SUCCESS
  if [ $exit_status -ne 0 ]; then
    symbol_color=$PROMPT_COLOR_FAIL
  fi
  SHORT_PROMPT="%F{$symbol_color}⏵%f "
  FULL_PROMPT="%F{$PROMPT_COLOR_PATH}%~%f
${SHORT_PROMPT}"
  if [ -n "$FIRST_PROMPT" ]; then
    unset FIRST_PROMPT
    PROMPT="$FULL_PROMPT"
  else
    PROMPT=$'\n'"$FULL_PROMPT"
  fi
  zle && zle reset-prompt
}

function zle-line-finish() {
  PROMPT="$SHORT_PROMPT"
  zle reset-prompt
}
zle -N zle-line-finish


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
# [[ ! -f ~/.config/zsh/.p10k.zsh ]] || source ~/.config/zsh/.p10k.zsh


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
    [[ ! "$line" =~ "^(cd|ls|mv|rm|open|exit|clear|nvim)($| )" ]]
}


# ------------------------------
# Plugin configs
# ------------------------------

# Set LS_COLORS
eval "$(gdircolors "${DOT}/.config/zsh/.colorrc")"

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
# eval "$(fzf --zsh)"

# Initialize zabrze(abbriviation)
# [!] You should initialize zabrze after setting key-bindings.
# [!] If abbreviations fail to expand and cause unexpected line breaks,
#     there might be an issue with this configuration file.
#     You should check the syntax and ensure config file.
eval "$(zabrze init --bind-keys)"
bindkey "/" __zabrze::expand-and-self-insert


# Activate mise(environment manager)
# eval "$(mise activate zsh)"
# ghcup-env(haskell)
# [ -f "${HOME}/.local/share/ghcup/env" ] && source "${HOME}/.local/share/ghcup/env"


# ------------------------------
# Aliases
# ------------------------------

alias cd='z'
alias ls='eza-ls'

alias now="date '+%Y%m%d%H%M%S'"
alias today="date '+%Y%m%d'"


# ------------------------------
# Functions
# ------------------------------


project() {
  local query="$1"
  local dest="$(fuzzy-find "$PROJECT" --type d --depth 1 --query "$query")"
  if [ -d "$dest" ]; then
    cd "$dest"
    return 0
  fi
  return 1
}
project-edit() {
  project "$1" && $EDITOR
}


dot() {
  local query="$1"
  local dest="$(find-dot "$query")"
  if [ -d "$dest" ]; then
    cd "$dest"
    return 0
  fi
  return 1
}
dot-edit() {
  dot "$1" && $EDITOR
}


# ------------------------------
# Widgets
# ------------------------------


function navi-widget() {
  BUFFER="navi"
  zle accept-line
}
zle -N navi-widget
bindkey '^k' navi-widget


function nvim-widget() {
  BUFFER="nvim"
  zle accept-line
}
zle -N nvim-widget
bindkey '^n' nvim-widget
