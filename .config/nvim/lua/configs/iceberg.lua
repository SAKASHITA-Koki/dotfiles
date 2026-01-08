vim.opt["termguicolors"] = true
vim.cmd("colorscheme iceberg")


local custom = {
  Whitespace = { link = "ErrorMsg" },
  Search = { bg = "#33374c" },
  CurSearch = { bg = "#33374c", bold = true, underline = true },
  IncSearch = { link = "CurSearch" },
  WinSeparator = { fg = "#242940", bg = "#0f1117" },

  NormalFloat = { bg = "bg" },
  FloatBorder = { fg = "fg", bg = "bg", link = "Comment" },

  YankHighlight = { link = "Search" },

  DiagnosticHint = { fg = "#6d7089" },
  DiagnosticUnderlineHint = { fg = "#6d7089", sp = "#6d7089", underline = true, bold = true },
  DiagnosticVirtualTextHint = { fg = "#6d7089" },
  DiagnosticSignHint = { fg = "#6d7089" },
  DiagnosticInfo = { fg = "#89b8c2" },
  DiagnosticUnderlineInfo = { fg = "#89b8c2", sp = "#89b8c2", underline = true, bold = true },
  DiagnosticVirtualTextInfo = { fg = "#697f85" },
  DiagnosticSignInfo = { fg = "#89b8c2" },
  DiagnosticWarn = { fg = "#e2a478" },
  DiagnosticUnderlineWarn = { fg = "#e2a478", sp = "#e2a478", underline = true, bold = true },
  DiagnosticVirtualTextWarn = { fg = "#755b4b" },
  DiagnosticSignWarn = { fg = "#e2a478" },
  DiagnosticError = { fg = "#e27878" },
  DiagnosticUnderlineError = { fg = "#e27878", sp = "#e27878", underline = true, bold = true },
  DiagnosticVirtualTextError = { fg = "#795759" },
  DiagnosticSignError = { fg = "#e27878" },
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
      vim.api.nvim_set_hl(0, "@type.elm", { link = "Constant" })
      vim.api.nvim_set_hl(0, "@constructor.elm", { link = "Constant" })
      vim.api.nvim_set_hl(0, "@punctuation.bracket.elm", { link = "Operator"})
      vim.api.nvim_set_hl(0, "@module.elm", { link = "Include" })
    end
  }
)

