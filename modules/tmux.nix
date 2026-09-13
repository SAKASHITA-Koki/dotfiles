{
  config,
  pkgs,
  ...
}:
let
  c = config.theme.colors;
in
{
  home.packages = [ pkgs.tmux ];
  xdg.configFile."tmux/tmux.conf".text = ''
    bind r source-file ''${XDG_CONFIG_HOME}/tmux/tmux.conf \; display "config reloaded"
    set -g  default-terminal "xterm-256color"
    set -ga terminal-overrides ",$TERM:Tc"
    set -g  default-shell "''${SHELL}"

    set-window-option -g mode-keys vi

    set -g prefix C-a
    unbind C-b

    bind C-a send-prefix

    bind C-s set -g status
    bind N previous-window

    bind h select-pane -L
    bind j select-pane -D
    bind k select-pane -U
    bind l select-pane -R

    bind -r C-h resize-pane -L 10
    bind -r C-l resize-pane -R 10
    bind -r C-j resize-pane -D 10
    bind -r C-k resize-pane -U 10

    bind s split-window -h
    bind v split-window -v

    set-option -g status-position top
    set-option -g status-justify "left"
    set-option -g base-index 1
    set-option -g status-bg "${c.background}"
    set-option -g status-fg "${c.dim.black}"
    set-option -g status-left ""
    set-option -g status-right ""
    set-window-option -g window-status-format "#[fg=${c.bright.black},bg=${c.background}] #I: #W #[default]"
    set-window-option -g window-status-current-format "#[fg=${c.bright.black},bg=${c.normal.black}] #I "
    set-window-option -g window-status-separator ""
  '';
}
