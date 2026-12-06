{ config, pkgs, ... }:
{
  home.packages = [ pkgs.i3 pkgs.dmenu pkgs.i3status ];
  xdg.configFile."i3/config".text = ''
    set $mod Mod4
    floating_modifier $mod

    bindsym $mod+Shift+q kill
    ${
      if config.apps.terminal != null
      then "bindsym $mod+Return exec ${config.apps.terminal.command}"
      else ""
    }
    bindsym $mod+d exec dmenu_run

    bindsym $mod+h focus left
    bindsym $mod+j focus down
    bindsym $mod+k focus up
    bindsym $mod+l focus right

    bindsym $mod+e mode "MOVE"
    mode "MOVE" {
      bindsym h move left
      bindsym j move down
      bindsym k move up
      bindsym l move right
      bindsym Shift+j move container to workspace next
      bindsym Shift+k move container to workspace prev
      bindsym Return mode "default"
      bindsym Escape mode "default"
      bindsym $mod+e mode "default"
    }

    bindsym $mod+s split v
    bindsym $mod+v split h
    bindsym $mod+f fullscreen toggle

    bindsym $mod+Shift+j workspace next
    bindsym $mod+Shift+k workspace prev

    bindsym $mod+Shift+c reload
    bindsym $mod+Shift+r restart
  '';
}
