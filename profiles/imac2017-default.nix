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
      programs.git = {
        userName = "sakashita";
        userEmail = "59007706+SAKASHITA-Koki@users.noreply.github.com";
        signing = {
          key = "BEE448CDDAE628FA";
          format = "openpgp";
          signer = "${pkgs.gnupg}/bin/gpg";
        };
        ignores = [ ".DS_Store" ];
      };
      home.packages = with pkgs; [
        alacritty
        bat
        coreutils
        curl
        eza
        fd
        ffmpeg
        fzf
        gnupg
        imagemagick
        jq
        navi
        neovim
        ripgrep
        tree
        yazi
        zoxide
      ];
    })
    ../modules/zsh.nix
    ../modules/git.nix
    ../modules/delta.nix
    ../modules/lazygit.nix
  ];
}
