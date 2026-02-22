{
  inputs,
  lib,
  config,
  pkgs,
  ...
}: let
  username = "imac2017";
in {
  nixpkgs = {
    config = {
      allowUnfree = true;
    };
  };

  home = {
    username = username;
    homeDirectory = "/Users/${username}";
    stateVersion = "24.11";

    packages = with pkgs; [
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
  };

  programs.home-manager.enable = true;
}
