vim.cmd("autocmd!")
vim.scriptencoding = "utf-8"
-- use " "(literal space). "<SPACE>" does NOT work :(
vim.g.mapleader = " "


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
  signs = {
    text = {
      [vim.diagnostic.severity.ERROR] = "󰅚",
      [vim.diagnostic.severity.WARN] = "󰀪",
      [vim.diagnostic.severity.INFO] = "󰋽",
      [vim.diagnostic.severity.HINT] = "󰌶",
    },
  },
  float = {
    header = '',
    border = 'rounded',
  },
  severity_sort = true,
})


require('options')
require('keymaps')
require('abbreviation')
require('commands')
require('autocmd')


local lazypath = vim.fn.stdpath("data") .. "/lazy/lazy.nvim"
if not vim.loop.fs_stat(lazypath) then
  vim.fn.system({
    "git",
    "clone",
    "--filter=blob:none",
    "https://github.com/folke/lazy.nvim.git",
    "--branch=stable", -- latest stable release
    lazypath,
  })
end
vim.opt.runtimepath:prepend(lazypath)
require("lazy").setup(require("plugins").spec)

