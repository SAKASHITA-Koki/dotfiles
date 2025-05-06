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
      # elm # use mise?
      eza
      fd
      ffmpeg
      fzf
      git
      git-lfs
      gnupg
      # google-chrome
      imagemagick
      jq
      lazygit
      # leiningen # use mise?
      mise
      navi
      neovim
      # notion
      # obsidian
      ripgrep
      tree
      yazi
      zoxide
    ];
  };

  programs.home-manager.enable = true;
}
