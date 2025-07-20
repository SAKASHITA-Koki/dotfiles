require('mason').setup()
local mason_lspconfig = require('mason-lspconfig')
mason_lspconfig.setup({
  ensure_installed = {
    -- 'tsserver',
    -- 'gdscript',
    -- 'astro',
  }
})


------------------------------


-- appearance customize
-- vim.diagnostic.config({
--   virtual_text = false,
--   signs = false,
--   float = {
--     header = '',
--     border = 'rounded',
--   },
--   virtual_lines = {
--     only_current_line = true,
--   },
--   -- virtual_lines = true,
-- })
vim.diagnostic.config({
  virtual_text = {
    format = function (diagnostic)
      return string.format(
        "%s [%s: %s]",
        diagnostic.message,
        diagnostic.source,
        diagnostic.code
      )
    end
  },
  signs = false,
  float = {
    header = '',
    border = 'rounded',
  },
  severity_sort = true,
})
vim.opt['signcolumn'] = "yes"
vim.fn.sign_define(
  "DiagnosticSignError",
  { text = "󰅚 ", texthl = "DiagnosticSignError", linehl = "", numhl = "" }
)
vim.fn.sign_define(
  "DiagnosticSignWarn",
  { text = "󰀪 ", texthl = "DiagnosticSignWarn", linehl = "", numhl = "" }
)
vim.fn.sign_define(
  "DiagnosticSignInfo",
  { text = "󰋽 ", texthl = "DiagnosticSignInfo", linehl = "", numhl = "" }
)
vim.fn.sign_define(
  "DiagnosticSignHint",
  { text = "󰌶 ", texthl = "DiagnosticSignHint", linehl = "", numhl = "" }
)

-- vim.lsp.handlers["textDocument/hover"] = vim.lsp.with(
--   vim.lsp.handlers.hover,
--   {
--     border = 'rounded',
--     width = 50,
--   }
-- )
-- vim.lsp.handlers['textDocument/signatureHelp'] = vim.lsp.with(
--   vim.lsp.handlers.signature_help,
--   {
--     border = 'rounded',
--   }
-- )


vim.lsp.config("*", {
  capabilities = require("cmp_nvim_lsp").default_capabilities(),
})

