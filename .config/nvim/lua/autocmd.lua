local autocmd = vim.api.nvim_create_autocmd

local id = vim.api.nvim_create_augroup("MyAutocmdGroup", { clear = true })


autocmd(
  { "VimResized", "WinEnter", "WinResized", "BufEnter", "CursorMoved" },
  {
    group = id,
    desc = "Keep the cursor in the middle of the window",
    callback = function()
      local winid = vim.api.nvim_get_current_win()
      local height = vim.fn.winheight(winid)
      vim.wo[winid].scrolloff = math.floor((height - 2) / 3)
    end,
  }
)


autocmd(
  { "TermOpen" },
  {
    group = id,
    desc = "Enter the insert mode when a terminal opened",
    callback = function()
      local winid = vim.api.nvim_get_current_win()
      vim.wo[winid].number = false
      vim.cmd("startinsert")
    end,
  }
)

autocmd(
  { "TermClose" },
  {
    group = id,
    desc = "Close the window when the terminal exited",
    callback = function()
      local win_config = vim.api.nvim_win_get_config(0)
      local is_hover = win_config.zindex ~= nil and win_config.zindex > 0
      if not is_hover then
        vim.api.nvim_feedkeys(
          vim.api.nvim_replace_termcodes("<CR>", true, true, true),
          "i",
          true
        )
      end
    end,
  }
)

autocmd(
  { "BufEnter" },
  {
    group = id,
    desc = "Custom keymaps for reading help",
    callback = function()
      if(vim.bo.buftype == "help") then
        vim.keymap.set("n", "<C-{>", "<C-t><C-o>", {
          buffer = 0,
          remap = false,
        })
      end
    end,
  }
)


autocmd(
  { "WinEnter" },
  {
    group = id,
    desc = "Enter the insert mode when the cursor moved to the terminal window",
    callback = function()
      if vim.bo.buftype == "terminal" then
        vim.cmd("startinsert")
      end
    end
  }
)


autocmd(
  { "FileType" },
  {
    group = id,
    desc = "Delete auto-generated nameless buffer",
    callback = function ()
      local current = vim.api.nvim_get_current_buf()
      for _, buf in ipairs(vim.api.nvim_list_bufs()) do
        if buf ~= current
          and vim.api.nvim_buf_is_loaded(buf)
          and vim.api.nvim_buf_get_name(buf) == ""
          and vim.bo[buf].buftype == ""
        then
          require("mini.bufremove").delete(buf)
        end
      end
    end,
  }
)


autocmd(
  { "FileType" },
  {
    group = id,
    desc = "Stop putting comments in front of new lines",
    callback = function ()
      vim.opt.formatoptions:remove("c")
      vim.opt.formatoptions:remove("r")
      vim.opt.formatoptions:remove("o")
    end
  }
)


autocmd(
  "TextYankPost",
  {
    callback = function()
      vim.highlight.on_yank({ higroup = 'YankHighlight', timeout = 300 })
    end,
  })


autocmd(
  "FileType",
  {
    group = id,
    desc = "Wipe out help buffer when closed",
    pattern = "help",
    callback = function (args)
      vim.api.nvim_set_option_value("bufhidden", "wipe", { scope = "local", buf = args.buf })
    end,
  }
)

