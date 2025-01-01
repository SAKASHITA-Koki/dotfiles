#!/usr/bin/env bash


set -u


source './zsh/.zshenv'


function _exists() {
  command -v "$1" >/dev/null 2>&1
}


function check_pkg_manager() {
  if _exists brew; then
    echo -e "$(brew --version) found"
  elif _exists apt; then
    echo -e "$(apt --version) found"
  else
    echo -e \
      "No supported package manager found." \
      "Please install apt or brew."
    exit 1
  fi
}


function _install_with_brew() {
  if ! _exists brew; then
    return 1
  fi
  brew install "$1"
  local status=$?
  if [ $status -eq 0 ]; then
    return 0
  else
    echo "Failed to install $1"
    return 1
  fi
}


function _install_with_apt() {
  if ! _exists apt; then
    return 1
  fi
  apt install -y "$1"
  local status=$?
  if [ $status -eq 0 ]; then
    return 0
  else
    echo "Failed to install $1"
    return 1
  fi
}


function _install() {
  if ! _exists "${2:-$1}"; then
    _install_with_brew "$1" || \
    _install_with_apt "$1"
  fi
}


function install_rust() {
  if ! _exists rustup; then
    curl --proto '=https' --tlsv1.2 -sSf https://sh.rustup.rs | sh
    source "${CARGO_HOME:-"${HOME}/.cargo"}/env"
    rustup self update
    rustup update
    echo -e "rustup, rustc, cargo installed"
  fi
}


function _install_with_cargo() {
  if ! _exists "${2:-$1}"; then
    if ! _exists cargo; then
      install_rust
    fi
    cargo install $1
    echo -e "${1:-$2} installed"
  fi
}


function _install_with_cargo_locked() {
  if ! _exists "${2:-$1}"; then
    if ! _exists cargo; then
      install_rust
    fi
    cargo install $1 --locked
    echo -e "${1:-$2} installed"
  fi
}


function install_coreutils() {
  _install coreutils
}


function install_mise() {
  _install mise
}


function install_curl() {
  _install curl
}


function install_git() {
  _install git
}


function install_nvim() {
  _install neovim nvim
}


function install_fzf() {
  _install fzf
}


# cat
function install_bat() {
  _install_with_cargo bat
}

# ls
function install_exa() {
  _install_with_cargo exa
}

# find
function install_fd() {
  _install_with_cargo fd-find "fd"
}

# grep
function install_rg() {
  _install_with_cargo ripgrep "rg"
}

# cd
function install_zoxide() {
  _install_with_cargo_locked zoxide "z"
}


function install_delta() {
  _install_with_cargo git-delta "delta"
}


function install_node() {
  if [ ! "$(mise ls | grep 'node')" ]; then
    mise use --global node@lts
  fi
}

function install_deno() {
  if [ ! "$(mise ls | grep 'deno')" ]; then
    mise use --global deno@latest
  fi
}

function install_python() {
  if [ ! "$(mise ls | grep 'python')" ]; then
    mise use --global python@latest
  fi
}


function install_navi() {
  _install_with_cargo navi
}


function install_zabrze() {
  _install_with_cargo zabrze
}


function install_yazi() {
  if ! _exists yazi; then
    _install_with_brew yazi
  fi
}


# ------------------------------


function setup() {
  check_pkg_manager
  install_coreutils
  install_curl
  install_git
  install_nvim
  install_fzf
  install_rust
  install_mise
  install_node
  install_deno
  install_python
  install_bat
  install_exa
  install_fd
  install_rg
  install_zoxide
  install_delta
  install_navi
  install_zabrze
  install_yazi
}


function create_links() {
  local DOTFILES="$(cd "$(dirname $0)" || exit 1; pwd)"
  local backup="${DOTFILES}/backup/$(date +%Y%m%d%H%M%S)"

  if [ ! -d $backup ]; then
    mkdir -p "$backup"
  fi

  local link_map="${DOTFILES}/link_map.csv"
  if [ ! -f "${link_map}" ]; then
    echo -e "${link_map} not found"
    exit 1
  fi
  if [[ "${HOME}" == "${DOTFILES}" ]]; then
    echo -e \
      "dotfiles directory cannot be the same" \
      "as your home directory."
    exit 1
  fi

  cat "${link_map}" |
  while read src_to_dest; do
    local raw_src=$(echo "${src_to_dest}" | awk -F ',' '{ print $1 }')
    local raw_dest=$(echo "${src_to_dest}" | awk -F ',' '{ print $2 }')

    local link_src="$(eval "echo ${raw_src}")"
    local link_dest="$(eval "echo ${raw_dest}")"

    if [[ -z "$link_src" || -z "$link_dest" ]]; then
      continue
    fi

    local link_dest_dir="$(dirname "${link_dest}")"
    if [[ ! -d "${link_dest_dir}" ]]; then
      mkdir -p "${link_dest_dir}"
    fi

    if [[ -L "${link_dest}" ]]; then
      rm -f "${link_dest}"
    fi

    if [[ -e "${link_dest}" ]]; then
      local backup_path="${backup}/$(echo "${link_dest}" | sed 's/^\/\{1,\}//')"

      mkdir -p "$(dirname $backup_path)"
      mv "${link_dest}" "${backup_path}"
    fi

    ln -snf "${link_src}" "${link_dest}"
  done

  rm -d "${backup}" 2>/dev/null
}


function main() {
  while [ $# -gt 0 ]; do
    case ${1} in
      --debug | -d)
        set -uex
        ;;
      --help | -h)
        echo -e "usage"
        exit 1
        ;;
      --link | -l)
        create_links
        exit 0
        ;;
    esac
    shift
  done

  setup
  create_links
}


main "$@"
