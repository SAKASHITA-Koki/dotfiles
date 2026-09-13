{
  nixpkgs,
  home-manager,
  inputs,
  overlays ? [],
  ...
}:
let
  system = "x86_64-darwin";
  username = "imac2017";
  homeDirectory = "/Users/${username}";
  theme = "iceberg";
  pkgs = import nixpkgs {
    inherit system overlays;
    config.allowUnfree = true;
  };
  local-lib = import ../lib { inherit (pkgs) lib; };
in
home-manager.lib.homeManagerConfiguration {
  inherit pkgs;
  extraSpecialArgs = { inherit inputs local-lib; };
  modules = [
    ({ pkgs, config, ... }: {
      config = {
        home = {
          inherit username homeDirectory;
          stateVersion = "25.05";
          sessionVariables = {
            GNUPGHOME = "${config.xdg.configHome}/gnupg";
          };
        };
        theme.active = theme;
        xdg.enable = true;
        programs = {
          home-manager.enable = true;
          git = {
            enable = true;
            userName = "sakashita";
            userEmail = "59007706+SAKASHITA-Koki@users.noreply.github.com";
            signing = {
              key = "BEE448CDDAE628FA";
              format = "openpgp";
              signer = "${pkgs.gnupg}/bin/gpg";
            };
            ignores = [ ".DS_Store" ".localized" ];
          };
        };
      };
      options = local-lib.options;
    })
    {
      home.packages = with pkgs; [
        coreutils
        curl
        eza
        fd
        gnupg
        imagemagick
        jq
        ripgrep
        tree
      ];
    }
    ../theme-options.nix
    ../modules/alacritty.nix
    ../modules/bat.nix
    ../modules/zsh.nix
    ../modules/zsh/project.nix
    ../modules/zsh/project-edit.nix
    ../modules/zsh/navi.nix
    ../modules/zsh/nvim.nix
    ../modules/git.nix
    ../modules/delta.nix
    ../modules/direnv.nix
    ../modules/lazygit.nix
    ../modules/nvim.nix
    ../modules/fzf.nix
    ../modules/ffmpeg.nix
    ../modules/navi
    ../modules/tmux.nix
    ../modules/yazi.nix
    ../modules/zoxide.nix
    (local-lib.modularize-commands [
      ../commands/eza-ls.nix
      ../commands/fuzzy-find.nix
      ../commands/preview.nix
      ../commands/live-grep.nix
      ../commands/notify.nix
      ../commands/git-stash-fzf.nix
    ])
  ];
}
