export LANG="en_US.UTF-8"
export LC_CTYPE="en_US.UTF-8"
# export TERM=screen-256color
export TERM='xterm-256color'
export GPG_TTY=$(tty)
export EDITOR=nvim
export OPENER=open


export XDG_CONFIG_HOME="${XDG_CONFIG_HOME:-$HOME/.config}"
export XDG_CACHE_HOME="${XDG_CACHE_HOME:-$HOME/.cache}"
export XDG_DATA_HOME="${XDG_DATA_HOME:-$HOME/.local/share}"
export XDG_STATE_HOME="${XDG_STATE_HOME:-$HOME/.local/state}"
export XDG_BIN_HOME="${XDG_BIN_HOME:-$HOME/.local/bin}"
export XDG_RUNTIME_DIR="${XDG_RUNTIME_DIR:-/run/user/$UID}"


export PROJECT="${HOME}/Projects"
export DOT="${HOME}/dotfiles"

export PATH="${DOT}/bin:${PATH}"

# zsh
export ZDOTDIR="${XDG_CONFIG_HOME}/zsh"
export SHELL_SESSIONS_DISABLE=1
export HISTFILE="${XDG_STATE_HOME}/zsh/history"

# fzf
export FZF_DEFAULT_OPTS="--color='hl:green,hl+:green,bg+:#272c42,gutter:#161821,header:#616E88,info:#242940,pointer:magenta,marker:magenta' --cycle --border=rounded --height=75% --layout=reverse --bind ctrl-a:toggle-all,ctrl-d:deselect-all,pgdn:preview-down,pgup:preview-up"

# gnupg
export GNUPGHOME="${XDG_CONFIG_HOME}/gnupg"

# rust (cargo)
export RUSTUP_HOME="${XDG_CONFIG_HOME}/rustup"
export CARGO_HOME="${XDG_CONFIG_HOME}/cargo"
. "${CARGO_HOME}/env"

# Haskell (GHCup)
export GHCUP_USE_XDG_DIRS=true

# Elm
export ELM_HOME="${XDG_CONFIG_HOME}/elm"

# Clojure
export LEIN_HOME="${XDG_DATA_HOME}/lein"

# npm
export NPM_CONFIG_INIT_MODULE="${XDG_CONFIG_HOME}/npm/config/npm-init.js"
export NPM_CONFIG_CACHE="${XDG_CACHE_HOME}/npm"
export NPM_CONFIG_TMP="${XDG_RUNTIME_DIR}/npm"

# terminfo
export TERMINFO="${XDG_DATA_HOME}/terminfo"
export TERMINFO_DIRS="${XDG_DATA_HOME}/terminfo:/usr/share/terminfo"

# less
export LESSHISTFILE="${XDG_STATE_HOME}/less/history"

# navi
export NAVI_CONFIG="$XDG_CONFIG_HOME/navi/config.yaml"
export NAVI_PATH="$XDG_CONFIG_HOME/navi/cheats/"

# stack
export STACK_ROOT="${XDG_DATA_HOME}/stack"
export STACK_XDG=1

# variables
export mail='59007706+SAKASHITA-Koki@users.noreply.github.com'

