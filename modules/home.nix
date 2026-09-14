{ config, ... }:
{
  home = {
    username = config.system.username;
    homeDirectory = config.system.homeDirectory;
    stateVersion = config.system.stateVersion;
    sessionVariables = {
      GNUPGHOME = "${config.xdg.configHome}/gnupg";
    };
  };
  xdg.enable = true;
  programs.home-manager.enable = true;
}
