require('mason').setup()

vim.lsp.config("*", {
  capabilities = require("cmp_nvim_lsp").default_capabilities(),
})

require('mason-lspconfig').setup({
  automatic_enable = true,
})

