
local map = {

  n = {
    U = { "<C-r>", "Redo" },
    -- Move cursor to other windows
    sh = { "<c-w>h", "Move to the left window" },
    sj = { "<c-w>j", "Move to the below window" },
    sk = { "<c-w>k", "Move to the above window" },
    sl = { "<c-w>l", "Move to the right window" },
    -- Move windows around
    sH = { "<c-w>H", "Move window to left" },
    sJ = { "<c-w>J", "Move window to bottom" },
    sK = { "<c-w>K", "Move window to top" },
    sL = { "<c-w>L", "Move window to right" },
    ["<C-r>"] = { "<C-w>r", "Rotate windows" },
    SH = { "<C-w>H<C-w>l", "Swap the current window with left" },
    SJ = { "<C-w>J<C-w>k", "Swap the current window with below" },
    SK = { "<C-w>K<C-w>j", "Swap the current window with above" },
    SL = { "<C-w>L<C-w>h", "Swap the current window with right" },
    -- Switch buffers
    ["<C-b>"] = {
      function ()
        vim.api.nvim_command("bnext")
      end,
      "Switch to next buffer"
    },
    ["<C-S-b>"] = {
      function ()
        vim.api.nvim_command("bprevious")
      end,
      "Switch to previous buffer"
    },
    -- Switch tabs
    ["<C-t>"] = {
      function ()
        vim.api.nvim_command("tabn")
      end,
      "Switch to next tab"
    },
    ["<C-S-t>"] = {
      function ()
        vim.api.nvim_command("tabprevious")
      end,
      "Switch to previous tab"
    },
    ["<LEADER>1"] = {
      function ()
        vim.api.nvim_command("tabn 1")
      end,
      "Switch to tab 1"
    },
    ["<LEADER>2"] = {
      function ()
        vim.api.nvim_command("tabn 2")
      end,
      "Switch to tab 2"
    },
    ["<LEADER>3"] = {
      function ()
        vim.api.nvim_command("tabn 3")
      end,
      "Switch to tab 3"
    },
    ["<LEADER>4"] = {
      function ()
        vim.api.nvim_command("tabn 4")
      end,
      "Switch to tab 4"
    },
    ["<LEADER>5"] = {
      function ()
        vim.api.nvim_command("tabn 5")
      end,
      "Switch to tab 5"
    },
    ["<LEADER>6"] = {
      function ()
        vim.api.nvim_command("tabn 6")
      end,
      "Switch to tab 6"
    },
    ["<LEADER>7"] = {
      function ()
        vim.api.nvim_command("tabn 7")
      end,
      "Switch to tab 7"
    },
    ["<LEADER>8"] = {
      function ()
        vim.api.nvim_command("tabn 8")
      end,
      "Switch to tab 8"
    },
    ["<LEADER>9"] = {
      function ()
        vim.api.nvim_command("tabn 9")
      end,
      "Switch to tab 9"
    },

    -- Better cursor move
    j = {
      function ()
        if vim.fn.reg_recording() ~= '' or vim.fn.reg_executing() ~= '' then
          return "gj"
        else
          return "<Plug>(accelerated_jk_gj)"
        end
      end,
      "Move cursor above",
      { dependencies = { "rainbowhxch/accelerated-jk.nvim" }, expr = true },
    },
    k = {
      function ()
        if vim.fn.reg_recording() ~= '' or vim.fn.reg_executing() ~= '' then
          return "gk"
        else
          return "<Plug>(accelerated_jk_gk)"
        end
      end,
      "Move cursor above",
      { dependencies = { "rainbowhxch/accelerated-jk.nvim" }, expr = true },
    },
    H = { "^", "Move cursor to the start of current line" },
    L = { "$", "Move cursor to the end of current line" },
    J = { "<C-d>", "Move cursor down half of the window" },
    K = { "<C-u>", "Move cursor up half of the window" },

    -- Jump
    M = { "`", "Jump" },
    ["]]"] = { "<C-i>", "Goto newer position in jump list" },
    ["[["] = { "<C-o>", "Goto older position in jump list" },
    -- f = {
    --   function ()
    --     require("hop").hint_char1({ current_line_only = true })
    --   end,
    --   "Jump",
    --   { dependencies = { "smoka7/hop.nvim" } },
    -- },
    -- ["_f"] = { "f", 'Escaped normal "f"', { dependencies = { "smoka7/hop.nvim" } } },
    ["<C-f>"] = {
      function ()
        require("hop").hint_char2({ current_line_only = true, multi_windows = true })
      end,
      "Jump",
      { dependencies = { "smoka7/hop.nvim" } },
    },
    F = {
      function ()
        require("hop").hint_char1({ current_line_only = false, multi_windows = true })
      end,
      "Jump across windows",
      { dependencies = { "smoka7/hop.nvim" } },
    },
    -- ["<C-S-f>"] = {
    --   function ()
    --     require("hop").hint_char2({ current_line_only = false, multi_windows = true })
    --   end,
    --   "Jump across windows",
    --   { dependencies = { "smoka7/hop.nvim" } },
    -- },
    -- ["_F"] = { "F", 'Escaped normal "F"', { dependencies = { "smoka7/hop.nvim" } } },
    -- t = {
    --   function ()
    --     require("hop").hint_char1({ current_line_only = true, hint_offset = -1 })
    --   end,
    --   "Jump",
    --   { dependencies = { "smoka7/hop.nvim" } },
    -- },
    -- ["_t"] = { "t", 'Escaped normal "t"', { dependencies = { "smoka7/hop.nvim" } } },

    p = {
      "<Plug>(YankyPutAfter)",
      "Put after",
      { dependencies = { "gbprod/yanky.nvim" }},
    },
    P = {
      "<Plug>(YankyPutBefore)",
      "Put before",
      { dependencies = { "gbprod/yanky.nvim" }},
    },
    ["<C-p>"] = {
      "<Plug>(YankyPreviousEntry)",
      "Yanky previous",
      { dependencies = { "gbprod/yanky.nvim" }},
    },
    ["<C-S-p>"] = {
      "<Plug>(YankyNextEntry)",
      "Yanky next",
      { dependencies = { "gbprod/yanky.nvim" }},
    },

    -- Increment and decrement
    ["+"] = { "<C-a>", "Increment" },
    ["-"] = { "<C-x>", "Decrement" },

    ["__"] = {
      function ()
        vim.fn.setreg("/", vim.fn.expand("<cword>"))
        vim.o.hlsearch = true
      end,
      "Search the word under the cursor",
      { silent = false }
    },
    ["<ESC><ESC>"] = { ":noh<CR>", "No highlight search" },
    -- Move current line
    ["<c-j>"] = { '"zdd"zp', "Move current line down" },
    ["<c-k>"] = { '"zdd<UP>"zP', "Move current line up" },
    -- Substitute operators
    s = {
      function ()
        require("substitute").operator()
      end,
      "Substitute operator",
      { dependencies = { "gbprod/substitute.nvim" } },
    },
    ss = {
      function ()
        require("substitute").line()
      end,
      "Substitute line",
      { dependencies = { "gbprod/substitute.nvim" } },
    },
    S = {
      function ()
        require("substitute").eol()
      end,
      "Substitute to end of the line",
      { dependencies = { "gbprod/substitute.nvim" } },
    },
    -- Join / Split
    gj = {
      function ()
        -- require("treesj").split()
        local langs = require("treesj.langs")["presets"]
        if langs[vim.bo.filetype] then
          require("treesj").split()
        else
          require("mini.splitjoin").split()
        end
      end,
      "Split node under the curosr",
      {
        dependencies = {
          "gbprod/substitute.nvim",
          "echasnovski/mini.splitjoin",
        }
      },
    },
    gk = {
      function ()
        -- require("treesj").join()
        local langs = require("treesj.langs")["presets"]
        if langs[vim.bo.filetype] then
          require("treesj").join()
        else
          require("mini.splitjoin").join()
        end
      end,
      "Join node under the cursor",
      {
        dependencies = {
          "gbprod/substitute.nvim",
          "echasnovski/mini.splitjoin",
        }
      },
    },
    ["g*"] = {
      "*''cgn",
      "Substitute the word under cursor"
    },

    ["<C-s>"] = { ":w<CR>", "Save current file" },

    ["<LEADER>f"] = {
      function ()
        require("telescope.builtin").find_files()
      end,
      "Find file",
      { dependencies = { "nvim-telescope/telescope.nvim" } },
    },
    ["<LEADER>j"] = {
      function ()
        require("neo-tree.command").execute({ action = "focus" })
      end,
      "Open File System",
      { dependencies = { "nvim-neo-tree/neo-tree.nvim" } }
    },
    ["<LEADER>l"] = {
      function () require("telescope.builtin").live_grep() end,
      "Find line",
      { dependencies = { "nvim-telescope/telescope.nvim" } },
    },
    ["<LEADER>b"] = {
      function () require("telescope.builtin").buffers() end,
      "Find buffer",
      { dependencies = { "nvim-telescope/telescope.nvim" } },
    },
    ["?"] = {
      function () require("telescope.builtin").help_tags() end,
      "Search help",
      { dependencies = { "nvim-telescope/telescope.nvim" } },
    },
    ["<LEADER>r"] = {
      function () vim.cmd([[Lspsaga finder]]) end,
      "Show references",
      { dependencies = { "nvimdev/lspsaga.nvim"} },
    },
    gr = {
      function () vim.cmd([[Lspsaga rename]]) end,
      "Rename",
      { dependencies = { "nvimdev/lspsaga.nvim"} },
    },
    ["<LEADER>d"] = {
      function () vim.cmd([[Lspsaga peek_definition]]) end,
      "Peek definition",
      { dependencies = { "nvimdev/lspsaga.nvim"} },
    },
    ["<LEADER>D"] = {
      function () require("telescope.builtin").lsp_workspace_symbols() end,
      "Find symbol",
      { dependencies = { "nvim-telescope/telescope.nvim" } },
    },
    ["<LEADER>o"] = {
      function () vim.cmd([[Lspsaga outline]]) end,
      "Show outline",
      { dependencies = { "nvimdev/lspsaga.nvim"} },
    },
    ["<LEADER>/"] = {
      function () require("telescope.builtin").treesitter() end,
      "Find symbols",
      { dependencies = { "nvim-telescope/telescope.nvim" } },
    },
    ["<LEADER>e"] = {
      function () require("telescope.builtin").diagnostics() end,
      "List diagnostics",
      { dependencies = { "nvim-telescope/telescope.nvim" } },
    },
    ["<LEADER>t"] = {
      function ()
        require("configs/toggleterm").terminal:toggle()
      end,
      "Open terminal",
      { dependencies = { "akinsho/toggleterm.nvim" } },
    },
    ["<LEADER>g"] = {
      function ()
        require("configs/toggleterm").lazygit:toggle()
      end,
      "Open lazygit",
      { dependencies = { "akinsho/toggleterm.nvim" } },
    },
    -- ["<LEADER>c"] = {
    --   function ()
    --     local current_file_path = vim.fn.expand("%")
    --     vim.cmd("Git add " .. current_file_path)
    --     local timer = vim.uv.new_timer()
    --     timer:start(100, 0, function ()
    --       require("configs/toggleterm").lazygit_auto_commit:toggle()
    --     end)
    --   end,
    --   "Open lazygit",
    --   { dependencies = {
    --     "akinsho/toggleterm.nvim",
    --     "dinhhuy258/git.nvim",
    --   } },
    -- },
    ["<C-n>"] = {
      function () vim.diagnostic.goto_next({ float = true }) end,
      "Goto next diagnostic"
    },
    ["<C-S-n>"] = {
      function () vim.diagnostic.goto_prev({ float = true }) end,
      "Goto previous diagnostic"
    },
    ["<LEADER><LEADER>"] = {
      function ()
        local diagnostics = vim.diagnostic.get(0)
        local cursor = vim.api.nvim_win_get_cursor(0)
        local line = cursor[1] - 1
        local column = cursor[2]
        for _, diagnostic in ipairs(diagnostics) do
          local one_line = (diagnostic.lnum == diagnostic.end_lnum) and diagnostic.lnum == line and diagnostic.col <= column and column <= diagnostic.end_col
          local start = diagnostic.lnum == line and diagnostic.end_lnum < line and diagnostic.col <= column
          local end_ = diagnostic.lnum < line and diagnostic.end_lnum == line and column <= diagnostic.end_col
          if one_line or start or end_ then
            vim.diagnostic.open_float()
            return
          end
        end
        local win_config = vim.api.nvim_win_get_config(0)
        local is_hover = win_config.zindex ~= nil and win_config.zindex > 0
        if is_hover then
          vim.api.nvim_win_close(0, false)
        else
          vim.lsp.buf.hover()
        end
      end,
      "Open diagnostic or hint in float window"
    },

    -- ["<LEADER>g"] = {
    --   ":1ToggleTerm<CR>",
    --   "Toggle lazygit",
    --   { dependencies = { "akinsho/toggleterm.nvim" } },
    -- },

    ["|"] = {
      ":ToggleHLChunk<CR>",
      "Toggle indent highlight",
      { dependencies = { "shellRaining/hlchunk.nvim" } },
    },

    ["q:"] = {
      ":q",
      "Disable command history",
      { silent = false }
    },
    ["q?"] = { "", "Disable command history" },
    ["q/"] = { "", "Disable command history" },

  },


  i = {
    jj = { "<ESC>", "Switch to Normal mode" },

    ["<C-h>"] = { "<ESC>^i", "Move cursor to the start of current line" },
    ["<C-j>"] = { "<ESC>o", "Append a new line below the current line" },
    ["<C-k>"] = { "<ESC>O", "Appent a new line above the current line" },
    ["<C-l>"] = { "<ESC>A", "Move cursor to the end of current line" },

    -- [",,"] = { "<ESC>mzA,<ESC>`za", 'Append "," to current line' },
    -- [";;"] = { "<ESC>mzA;<ESC>`za", 'Append ";" to current line' },
    ["<C-,>"] = { "<ESC>mzA,<ESC>`za", 'Append "," to current line' },
    ["<C-;>"] = { "<ESC>mzA;<ESC>`za", 'Append ";" to current line' },

    ["<C-p>"] = { "<ESC>p`[i", "p paste in insert mode" },
    ["<C-S-p>"] = { "<ESC>P`[i", "P paste in insert mode" },


    -- ["<Tab>"] = {
    --   function ()
    --     local ls = require("luasnip")
    --     if ls.expand_or_jumpable() then
    --       ls.expand_or_jump()
    --     else
    --       vim.api.nvim_feedkeys(
    --         vim.api.nvim_replace_termcodes("\t", true, true, true),
    --         "i",
    --         true
    --       )
    --     end
    --   end,
    --   "Luasnip: Super-tab",
    --   { noremap = false }
    -- },
    -- ["<S-Tab>"] = {
    --   function ()
    --     require("luasnip").jump(-1)
    --   end,
    --   "Luasnip: Jump backwards"
    -- }
  },


  v = {
    v = { "<C-v>", "Enter visual-block mode" },
    -- Move selected block
    ["<C-j>"] = { '"zx"zp`[V`]', "Move selected block down" },
    ["<C-k>"] = { '"zx<UP>"zP`[V`]', "Move selected block up" },
  },


  c = {
    ["<C-h>"] = { "<LEFT>", "Move cursor left" },
    ["<C-l>"] = { "<RIGHT>", "Move cursor right" }
  },


  t = {
    ["<C-w>"] = { "<C-\\><C-n><C-w>", "Move window" },
    ["<ESC><ESC><ESC>"] = { "<C-\\><C-n>", "Switch to normal mode" }
  },

  s = {
    ["<Tab>"] = {
      function ()
        require("luasnip").jump(1)
      end,
      "Luasnip: Jump forwards",
      { dependencies = { "L3MON4D3/LuaSnip" } },
    },
    ["<S-Tab>"] = {
      function ()
        require("luasnip").jump(-1)
      end,
      "Luasnip: Jump backwards",
      { dependencies = { "L3MON4D3/LuaSnip" } },
    }
  },

  x = {

    s = {
      function ()
        require("substitute").visual()
      end,
      "Substitute visual",
      { dependencies = { "gbprod/substitute.nvim" } },
    },

  },

  o = {

    F = {
      function ()
        require("hop").hint_char1({ current_line_only = true })
      end,
      "Jump current line",
      { dependencies = { "smoka7/hop.nvim" } },
    },
    -- ["_f"] = {
    --   "f",
    --   'Escaped normal "f"',
    --   { dependencies = { "smoka7/hop.nvim" } }
    -- },
    T = {
      function ()
        require("hop").hint_char1({
          current_line_only = true,
          hint_offset = -1,
        })
      end,
      "Jump current line",
      { dependencies = { "smoka7/hop.nvim" } },
    },
    -- ["_t"] = {
    --   "t",
    --   'Escaped normal "t"',
    --   { dependencies = { "smoka7/hop.nvim" } },
    -- },

    H = { "^", "Move cursor to the start of current line" },
    L = { "$", "Move cursor to the end of current line" },

  }

}




local arr = require("libs.array")
local tbl = require("libs.table")

local plugins = require("plugins").plugins
local reserved_keys = require("plugins").reserved_keys
local conflicting_reserved_keys = require("plugins").conflicting_reserved_keys



local valified_keymaps = {}
local dependencies_not_found = {}
local conflicting_with_reserved_keys = {}


for mode, mappings in pairs(map) do
  for lhs, mapping in pairs(mappings) do
    local rhs = mapping[1]
    local desc = mapping[2] or ""
    local options = mapping[3] or {}
    local dependencies = options["dependencies"] or {}

    local conflicting_reserved_key = (
      reserved_keys[mode]
      and reserved_keys[mode][lhs]
      or nil
    )
    if conflicting_reserved_key ~= nil then
      table.insert(
        conflicting_with_reserved_keys,
        {
          mode = mode,
          lhs = lhs,
          desc = desc,
          conflicting_plugin = conflicting_reserved_key["plugin_name"],
          reserve_desc = conflicting_reserved_key["desc"],
        }
      )
    else
      local unfound_dependencies = arr.subtract(dependencies, plugins)
      if #unfound_dependencies > 0 then
        table.insert(
          dependencies_not_found,
          {
            mode = mode,
            lhs = lhs,
            desc = desc,
            unfound_dependencies = unfound_dependencies
          }
        )
      else
        table.insert(
          valified_keymaps,
          {
            mode = mode,
            lhs = lhs,
            rhs = rhs,
            options = {
              desc = desc,
              noremap = tbl.with_default(options, "noremap", true),
              silent = tbl.with_default(options, "silent", true),
              nowait = tbl.with_default(options, "nowait", false),
              expr = tbl.with_default(options, "expr", false),
            }
          }
        )
      end
    end
  end
end



for _, keymap in ipairs(valified_keymaps) do
  vim.keymap.set(
    keymap["mode"],
    keymap["lhs"],
    keymap["rhs"],
    keymap["options"]
  )
end


local warning_message = ""
for _, err in ipairs(dependencies_not_found) do
  local dependencies = table.concat(err["unfound_dependencies"], ", ")
  warning_message = (
    warning_message
    .. "[" .. err["mode"] .. ":" .. err["lhs"] .. "] Dependencies NOT found. ("
    .. dependencies .. ")\n"
  )
end
for _, err in ipairs(conflicting_with_reserved_keys) do
  warning_message = (
    warning_message
    .. "[" .. err["mode"] .. ":" .. err["lhs"] .. "] Conflict with "
    .. err["conflicting_plugin"] .. ".\n"
  )
end
for mode, errs in pairs(conflicting_reserved_keys) do
  for lhs, err in pairs(errs) do
    local conflicting_plugins = '"' .. table.concat(
      arr.map(err, function (e) return e["plugin_name"] end),
      '", "'
    ) .. '"'
    warning_message = (
      warning_message
      .. "[" .. mode .. ":" .. lhs .. "] " .. conflicting_plugins
      .. " have a conflict of their reserved keys.\n"
    )
  end
end
if #warning_message > 0 then
    vim.api.nvim_create_autocmd(
      "VimEnter",
      {
        desc = "Warn keymapping problems",
        once = true,
        callback = function ()
          vim.notify(
            "Keymapping error:\n\n"
            .. warning_message
            .. "\nYou should check your keymaps.lua or plugins.lua",
            vim.log.levels.WARN
          )
        end
      }
    )
end

