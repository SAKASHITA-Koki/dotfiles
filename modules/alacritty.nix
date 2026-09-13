{
  config,
  pkgs,
  ...
}:
let
  c = config.theme.colors;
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
    foreground = "${c.foreground}"
    background = "${c.background}"

    [colors.cursor]
    text = "${c.background}"
    cursor = "${c.foreground}"

    [colors.selection]
    text = "CellForeground"
    background = "${c.dim.white}"

    [colors.normal]
    black = "${c.normal.black}"
    red = "${c.normal.red}"
    green = "${c.normal.green}"
    yellow = "${c.normal.yellow}"
    blue = "${c.normal.blue}"
    magenta = "${c.normal.magenta}"
    cyan = "${c.normal.cyan}"
    white = "${c.normal.white}"

    [colors.bright]
    black = "${c.bright.black}"
    red = "${c.bright.red}"
    green = "${c.bright.green}"
    yellow = "${c.bright.yellow}"
    blue = "${c.bright.blue}"
    magenta = "${c.bright.magenta}"
    cyan = "${c.bright.cyan}"
    white = "${c.bright.white}"

    [colors.dim]
    black = "${c.dim.black}"
    red = "${c.dim.red}"
    green = "${c.dim.green}"
    yellow = "${c.dim.yellow}"
    blue = "${c.dim.blue}"
    magenta = "${c.dim.magenta}"
    cyan = "${c.dim.cyan}"
    white = "${c.dim.white}"
  '';
}
