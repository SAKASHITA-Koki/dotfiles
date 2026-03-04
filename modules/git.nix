{
  pkgs,
  ...
}:
{
  programs.git = {
    enable = true;
    extraConfig = {
      core.ignorecase = false;
      init.defaultBranch = "main";
      rebase.autoSquash = true;
      rebase.autoStash = true;
      merge.conflictstyle = "zdiff3";
      push.default = "current";
      pull.default = "current";
      pull.rebase = false;
      log.date = "short";
      log.decorate = "short";
      log.abbrevCommit = true;
      log.graph = true;
      format.pretty = "%n%C(blue bold)%h	 %C(reset)%s%n	%C(red bold)%d%C(reset) %C(008)%ad - %an%C(reset)";
    };
    signing.signByDefault = true;
    ignores = [
      "*~"
    ];
    lfs.enable = true;
  };
}
