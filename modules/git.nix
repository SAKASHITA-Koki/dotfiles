{ config, pkgs, lib, ... }:
{
  home.packages = [ pkgs.git pkgs.git-lfs pkgs.gnupg ];
  xdg.configFile."git/config".text = lib.generators.toGitINI
    (lib.recursiveUpdate
      {
        user.name = "${config.identity.username}";
        user.email = "${config.identity.email}";
        user.signingKey = "${config.identity.signing-key}";

        core.ignorecase = false;
        commit.gpgSign = true;
        gpg.format = "openpgp";
        "gpg \"openpgp\"".program = "${pkgs.gnupg}/bin/gpg";
        init.defaultBranch = "main";
        log.abbrevCommit = true;
        log.date = "short";
        log.decorate = "short";
        log.graph = true;
        merge.conflictstyle = "zdiff3";
        pull.default = "current";
        pull.rebase = false;
        push.default = "current";
        merge.autoSquash = true;
        merge.autoStash = true;
        tag.gpgSign = true;
      }
      config.module-git.extra);
  xdg.configFile."git/ignore".text = ''
    *~
    .DS_Store
    .localized
  '';
}
