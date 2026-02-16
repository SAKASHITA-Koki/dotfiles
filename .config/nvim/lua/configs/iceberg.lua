vim.opt["termguicolors"] = true
vim.cmd("colorscheme iceberg")


local cs = {
  black     = "#0f1117",
  highlight = "#33374c",

  hint  = "#6d7089",
  info  = "#89b8c2",
  warn  = "#e2a478",
  error = "#e27878",

  hint_dim  = "#6d7089",
  info_dim  = "#697f85",
  warn_dim  = "#755b4b",
  error_dim = "#795759",
}


local custom = {
  Whitespace    = { link = "ErrorMsg" },
  Search        = { bg   = cs["highlight"] },
  CurSearch     = { bg   = cs["highlight"], bold = true, underline = true },
  IncSearch     = { link = "CurSearch" },
  YankHighlight = { link = "Search" },
  WinSeparator  = { link = "VertSplit" },
  TablineFill   = { reverse = false },


  NormalFloat = { link = "Normal" },
  FloatBorder = { link = "Comment" },


  DiagnosticHint            = { fg = cs["hint"] },
  DiagnosticUnderlineHint   = { fg = cs["hint"] , sp = cs["hint"], underline = true, bold = true },
  DiagnosticSignHint        = { fg = cs["hint"] },
  DiagnosticFloatingHint    = { link = "NormalFloat" },
  DiagnosticVirtualTextHint = { fg = cs["hint_dim"] },

  DiagnosticInfo            = { fg = cs["info"] },
  DiagnosticUnderlineInfo   = { fg = cs["info"], sp = cs["info"], underline = true, bold = true },
  DiagnosticSignInfo        = { fg = cs["info"]},
  DiagnosticFloatingInfo    = { fg = cs["info"], bg = "NONE" },
  DiagnosticVirtualTextInfo = { fg = cs["info_dim"]},

  DiagnosticWarn            = { fg = cs["warn"] },
  DiagnosticUnderlineWarn   = { fg = cs["warn"], sp = cs["warn"], underline = true, bold = true },
  DiagnosticSignWarn        = { fg = cs["warn"] },
  DiagnosticFloatingWarn    = { fg = cs["warn"], bg = "NONE" },
  DiagnosticVirtualTextWarn = { fg = cs["warn_dim"]},

  DiagnosticError            = { fg = cs["error"] },
  DiagnosticUnderlineError   = { fg = cs["error"], sp = cs["error"], underline = true, bold = true },
  DiagnosticSignError        = { fg = cs["error"] },
  DiagnosticFloatingError    = { fg = cs["error"], bg = "NONE" },
  DiagnosticVirtualTextError = { fg = cs["error_dim"]},
}


for name, config in pairs(custom) do
  vim.api.nvim_set_hl(0, name, config)
end


-- language specific customize
local id = vim.api.nvim_create_augroup("Iceberg", { clear = true })
vim.api.nvim_create_autocmd(
  { "BufNewFile", "BufRead" },
  {
    group = id,
    pattern = { "*.elm" },
    once = true,
    desc = "better code highlight for elm",
    callback = function ()
      vim.api.nvim_set_hl(0, "@type.elm",                { link = "Constant" })
      vim.api.nvim_set_hl(0, "@constructor.elm",         { link = "Constant" })
      vim.api.nvim_set_hl(0, "@punctuation.bracket.elm", { link = "Operator"})
      vim.api.nvim_set_hl(0, "@module.elm",              { link = "Include" })
    end
  })

