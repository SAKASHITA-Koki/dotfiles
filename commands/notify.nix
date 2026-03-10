{ pkgs, ... }:
{
  app = pkgs.writeShellApplication {
    name = "notify";
    runtimeInputs = with pkgs; [
      (if stdenv.isDarwin then terminal-notifier else libnotify)
    ];
    text = ''
      title="''${1:-Terminal}"
      body="''${2:-Done!}"

      if [[ "''${OSTYPE}" == "darwin"* ]]; then
        terminal-notifier -title "''${title}" -message "''${body}" -sender "com.apple.terminal-notifier"
      else
        notify-send "''${title}" "''${body}"
      fi
    '';
  };
}
