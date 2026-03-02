{
  home-manager,
  nixpkgs-macos-ventura,
  ...
} @inputs:
let
  system = "x86_64-darwin";
  username = "imac2017";
  homeDirectory = "/Users/${username}";
  pkgs = nixpkgs-macos-ventura.legacyPackages.${system};
in
home-manager.lib.homeManagerConfiguration {
  inherit pkgs;
  extraSpecialArgs = { inherit inputs; };
  modules = [
    {
      nixpkgs.config.allowUnfree = true;
      home = {
        username = username;
        homeDirectory = homeDirectory;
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
      xdg.enable = true;
      programs.home-manager.enable = true;
    }
    ../modules/zsh.nix
  ];
}
