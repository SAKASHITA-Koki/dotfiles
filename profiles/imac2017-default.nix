{
  nixpkgs,
  home-manager,
  create-profile,
  inputs,
  ...
}:
let
  system = "x86_64-darwin";
  username = "imac2017";
in
create-profile {
  inherit system username nixpkgs home-manager inputs;
  homeDirectory = "/Users/${username}";
  modules = [
    ({ pkgs, ... }: {
      home.packages = with pkgs; [
        alacritty
        bat
        coreutils
        curl
        delta
        eza
        fd
        ffmpeg
        fzf
        git
        git-lfs
        gnupg
        imagemagick
        jq
        lazygit
        navi
        neovim
        ripgrep
        tree
        yazi
        zoxide
      ];
    })
    ../modules/zsh.nix
  ];
}
