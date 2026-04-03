{
  pkgs,
  config,
  lib,
  ...
}:
{
  nixpkgs.config.allowUnfree = true;
  home.sessionVariables = {
    LANG = "en_US.UTF-8";
    TERM = "xterm-256color";
    SHELL = "${pkgs.zsh}/bin/zsh";
    EDITOR = "nvim";
    OPENER = "open";
  };
  home.shellAliases = config.shared.aliases // {
    now = "date '+%Y%m%d%H%M%S'";
    today = "date '+%Y%m%d'";
  };
  shared.shell = "${pkgs.zsh}/bin/zsh";
  programs.zsh = {
    enable = true;
    package = pkgs.zsh;
    dotDir = ".config/zsh";
    history = {
      size = 3000;
      path = "${config.xdg.dataHome}/zsh/zsh_history";
      ignorePatterns = [ "ls" "open" "exit" "clear" "nvim" ];
    };
    enableCompletion = true;
    autosuggestion.enable = true;
    autosuggestion.strategy = [ "history" "completion" ];
    syntaxHighlighting.enable = true;
    zsh-abbr.enable = true;
    zsh-abbr.abbreviations = {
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
    initContent = lib.mkMerge [
      (builtins.readFile ../config/zsh/init.zsh)
      config.shared.shell-init
    ];
  };
}
