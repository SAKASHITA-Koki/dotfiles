require('mason').setup()
local mason_lspconfig = require('mason-lspconfig')
mason_lspconfig.setup({
  ensure_installed = {
    -- 'tsserver',
    -- 'gdscript',
    -- 'astro',
  }
})


vim.lsp.config("*", {
  capabilities = require("cmp_nvim_lsp").default_capabilities(),
})

