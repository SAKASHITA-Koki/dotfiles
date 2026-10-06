{
  config,
  pkgs,
  ...
}:
let
  p = config.palette;
  c = config.colors;
in
{
  home.packages = [ pkgs.alacritty ];
  xdg.configFile."alacritty/alacritty.toml".text = ''
    [cursor.style]
    shape = "Block"

    [font]
    size = 16
    offset = { x = 0, y = 4 }

    [font.normal]
    family = "JetBrainsMono Nerd Font"
    style = "Light"

    [[keyboard.bindings]]
    action = "ToggleFullScreen"
    key = "F11"
    mods = "Control"

    [mouse]
    hide_when_typing = true

    [window]
    decorations = "none"
    startup_mode = "Maximized"

    [window.padding]
    x = 12
    y = 10


    [colors.primary]
    foreground = "${c.normal.fg}"
    background = "${c.normal.bg}"

    [colors.cursor]
    text   = "${c.normal.bg}"
    cursor = "${c.normal.fg}"

    [colors.selection]
    text       = "${c.selected.fg}"
    background = "${c.selected.bg}"

    [colors.normal]
    black   = "${p.black}"
    red     = "${p.red}"
    green   = "${p.green}"
    yellow  = "${p.yellow}"
    blue    = "${p.blue}"
    magenta = "${p.magenta}"
    cyan    = "${p.cyan}"
    white   = "${p.white}"

    [colors.bright]
    black   = "${p.black   5}"
    red     = "${p.red     5}"
    green   = "${p.green   5}"
    yellow  = "${p.yellow  5}"
    blue    = "${p.blue    5}"
    magenta = "${p.magenta 5}"
    cyan    = "${p.cyan    5}"
    white   = "${p.white   5}"

    [colors.dim]
    black   = "${p.black   (-5)}"
    red     = "${p.red     (-5)}"
    green   = "${p.green   (-5)}"
    yellow  = "${p.yellow  (-5)}"
    blue    = "${p.blue    (-5)}"
    magenta = "${p.magenta (-5)}"
    cyan    = "${p.cyan    (-5)}"
    white   = "${p.white   (-5)}"

    [colors]
    draw_bold_text_with_bright_colors = false
  '';
}
