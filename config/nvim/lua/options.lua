local options = {


  -- Basic
  shell = "zsh",
  background = "dark",
  backspace = { "indent", "eol", "start" },
  showcmd = false,
  virtualedit = "block",
  wildmode = "list:full",
  spell = false,
  formatoptions = "l",
  clipboard = "unnamedplus",
  timeoutlen = 500,



  -- Apprearance
  number = true,
  cursorline = true,
  laststatus = 2,
  statusline = "%m%f%=%l:%c [%p%%]",
  fillchars = {
    -- stl        ' '         statusline of the current window
    -- stlnc      ' '         statusline of the non-current windows
    -- wbr        ' '         window bar
    -- horiz      '─' or '-'  horizontal separators :split
    -- horizup    '┴' or '-'  upwards facing horizontal separator
    -- horizdown  '┬' or '-'  downwards facing horizontal separator
    -- vert       '│' or '|'  vertical separators :vsplit
    -- vertleft   '┤' or '|'  left facing vertical separator
    -- vertright  '├' or '|'  right facing vertical separator
    -- verthoriz  '┼' or '+'  overlapping vertical and horizontal separator
    -- fold       '·' or '-'  filling 'foldtext'
    -- foldopen   '-'         mark the beginning of a fold
    -- foldclose  '+'         show a closed fold
    -- foldsep    '│' or '|'  open fold middle marker
    -- diff       '-'         deleted lines of the 'diff' option
    -- msgsep     ' '         message separator 'display'
    -- eob        '~'         empty lines at the end of a buffer
    -- lastline   '@'         'display' contains lastline/truncate

    -- horiz     = '─',
    -- horizup   = '─',
    -- horizdown = '─',
    -- vert      = ' ',
    -- vertleft  = ' ',
    -- vertright = ' ',
    -- verthoriz = '─',
    horiz     = " ",
    horizup   = " ",
    horizdown = " ",
    vert      = " ",
    vertleft  = " ",
    vertright = " ",
    verthoriz = " ",
    eob = " ",
  },
  winborder = "single",
  signcolumn = "yes",
  wrap = false,


  -- Indentation

  -- When 'softtabstop' is zero, expandtab is disabled.
  -- Or when it is negative value(-1), the 'shiftwidth' value is used instead.
  --
  -- When 'shiftwidth' is zero, the 'tabstop' value is used instead.
  --
  -- So, both of values softtabstop=-1 and shiftwidth=0 results in
  -- the 'tabstop' value.
  smartindent = false,
  autoindent = true,
  expandtab = true,
  tabstop = 2,
  softtabstop = -1,
  shiftwidth = 0,

  -- Make tabs and spaces visible
  list = true,
  listchars = { tab = "  ▸", lead = "·", trail = "·" },


  -- Searching
  ignorecase = true,
  smartcase = true,
  incsearch = true,
  wrapscan = true,
  hlsearch = false


}


for key, value in pairs(options) do
  vim.opt[key] = value
end


return options
