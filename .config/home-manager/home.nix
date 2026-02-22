{
  inputs,
  lib,
  config,
  pkgs,
  ...
}:
{
  nixpkgs = {
    config = {
      allowUnfree = true;
    };
  };

  home = {
    stateVersion = "25.05";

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
