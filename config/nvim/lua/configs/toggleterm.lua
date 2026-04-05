local M = {}


local Terminal = require("toggleterm.terminal").Terminal

local lazygit_command_delay = 500


M.terminal = Terminal:new({
  direction = "float",
  float_opts = {
    -- border = "rounded",
  },
  on_open = function (_)
    vim.cmd("startinsert!")
  end
})


M.lazygit = Terminal:new({
  cmd = "lazygit",
  dir = "git_dir",
  direction = "float",
  float_opts = {
    -- border = "rounded",
  },
})


M.lazygit_all_commit = Terminal:new({
  cmd = "lazygit",
  dir = "git_dir",
  direction = "float",
  float_opts = {
    -- border = "rounded",
  },
  on_open = function (_)
    local timer = vim.uv.new_timer()
    timer:start(lazygit_command_delay, 0, vim.schedule_wrap(function()
      vim.api.nvim_feedkeys(
        vim.api.nvim_replace_termcodes("ac", true, true, true),
        "in",
        true
      )
    end))
  end
})


M.lazygit_auto_commit = Terminal:new({
  cmd = "lazygit",
  dir = "git_dir",
  direction = "float",
  float_opts = {
    -- border = "rounded",
  },
  on_open = function (_)
    local timer = vim.uv.new_timer()
    timer:start(lazygit_command_delay, 0, vim.schedule_wrap(function()
      vim.api.nvim_feedkeys(
        vim.api.nvim_replace_termcodes("c", true, true, true),
        "in",
        true
      )
    end))
  end
})


return M
