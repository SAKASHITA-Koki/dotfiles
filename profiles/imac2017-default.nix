{
  home-manager,
  nixpkgs-macos-ventura,
  ...
} @inputs: let
  system = "x86_64-darwin";
  username = "imac2017";
  pkgs = nixpkgs-macos-ventura.legacyPackages.${system};
  homeDirectory = "/Users/${username}";
  projectDirectory = "${homeDirectory}/Projects";
  dotDirectory = "${homeDirectory}/dotfiles";
  notesDirectory = "${homeDirectory}/Notes";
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
        sessionVariables = {
          LANG = "en_US.UTF-8";
          LC_CTYPE = "en_US.UTF-8";
          TERM = "xterm-256color";
          EDITOR = "nvim";
          OPENER = "open";
          FZF_DEFAULT_OPTS = ''
            --color='hl:green,hl+:green,bg+:#272c42,gutter:#161821,header:#616E88,info:#242940,pointer:magenta,marker:magenta'
            --cycle
            --border=rounded
            --height=75%
            --layout=reverse
            --bind ctrl-a:toggle-all,ctrl-d:deselect-all,pgdn:preview-down,pgup:preview-up
          '';
          PROJECT = projectDirectory;
          DOT = dotDirectory;
          NOTES = notesDirectory;
        };
        sessionPath = [
          "${dotDirectory}/bin"
        ];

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

      xdg = {
        enable = true;
        configFile = {
          "zsh/init.zsh" = { source = ../config/zsh/init.zsh; };
        };
      };

      programs.zsh = {
        enable = true;
        dotDir = ".config/zsh";
        enableCompletion = true;
        autosuggestion.enable = true;
        autosuggestion.strategy = [ "history" "completion" ];
        syntaxHighlighting.enable = true;
        zsh-abbr = {
          enable = true;
          abbreviations = {
            x = "exit";
            cl = "clear";
            lsa = "ls -a";
            lsl = "ls -l";
            n = "nvim";
            p = "project";
            pe = "project-edit";
            mkprj = "make-project";
            d = "dot";
            de = "dot-edit";
            q = "navi-queried";
            ffd = "fuzzy-find";
            frg = "live-grep";
            g = "git";
            gs = "git status";
            gl = "git log";
            st = "git-stash";
            sta = "git-stash";
            sw = "git-switch";
            swi = "git-switch";
            gp = "git pull";
            gpp = "git push";
            gr = "git rebase";
            lg = "lazygit";
            "../" = "cd ../";
          };
        };
        plugins = [
          {
            name = "zsh-completions";
            src = pkgs.zsh-completions;
          }
          {
            name = "zsh-autopair";
            src = pkgs.zsh-autopair;
            file = "share/zsh/zsh-autopair/autopair.zsh";
          }
        ];
        initExtra = ''
          if [ -f "$XDG_CONFIG_HOME/zsh/init.zsh" ]; then
            source "$XDG_CONFIG_HOME/zsh/init.zsh"
          fi
        '';
      };

      programs.home-manager.enable = true;
    }
  ];
}
