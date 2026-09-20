{
  name = "imac2017";
  system = rec {
    architecture = "x86_64-darwin";
    username = "imac2017";
    homeDirectory = "/Users/${username}";
    stateVersion = "25.05";
  };
  identity = import ../identities/sakashita.nix;
  apps = {
    terminal = "alacritty";
    editor = {
      name = "neovim";
      command = "nvim";
    };
  };
  theme = "iceberg";
  modules = [
    ../modules/alacritty.nix
    ../modules/bat.nix
    ../modules/zsh.nix
    ../modules/zsh/project.nix
    ../modules/zsh/project-edit.nix
    ../modules/zsh/navi.nix
    ../modules/zsh/nvim.nix
    ../modules/delta.nix
    ../modules/direnv.nix
    ../modules/lazygit.nix
    ../modules/nvim.nix
    ../modules/fzf.nix
    ../modules/git.nix
    ../modules/ffmpeg.nix
    ../modules/navi
    ../modules/tmux.nix
    ../modules/yazi.nix
    ../modules/zoxide.nix
    ((import ../lib/modularize-commands.nix) [
      ../commands/eza-ls.nix
      ../commands/fuzzy-find.nix
      ../commands/preview.nix
      ../commands/live-grep.nix
      ../commands/notify.nix
      ../commands/git-stash-fzf.nix
    ])
    ((import ../lib/modularize-packages.nix) [
      "coreutils"
      "curl"
      "eza"
      "fd"
      "gnupg"
      "imagemagick"
      "jq"
      "ripgrep"
      "tree"
    ])
  ];
}
