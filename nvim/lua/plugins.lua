local is_vscode = vim.g.vscode


local spec = {

  {
    "cocopon/iceberg.vim",
    lazy = false,
    priority = 1000,
    enabled = not is_vscode,
    config = function()
      require("configs/iceberg")
    end,
  },

  {
    "nvim-lualine/lualine.nvim",
    enabled = not is_vscode,
    dependencies = {
      "nvim-tree/nvim-web-devicons",
      "folke/noice.nvim",
    },
    config = function ()
      require("configs/lualine")
    end
  },

  -- {
  --   "tpope/vim-fugitive",
  --   lazy = true,
  -- },

  {
    "dinhhuy258/git.nvim",
    lazy = true,
    event = "VeryLazy",
    opts = {
      default_mappings = false,
    }
  },

  {
    "lewis6991/gitsigns.nvim",
    enabled = not is_vscode,
    lazy = true,
    event = "VeryLazy",
    opts = {
      numhl = true,
    },
  },

  {
    "b0o/incline.nvim",
    lazy = true,
    event = "VeryLazy",
    opts = {
      window = {
        padding = 2,
        margin = {
          horizontal = 0,
          vertical = 2,
        },
        placement = {
          vertical = "top",
          horizontal = "center",
        },
        winhighlight = {
          inactive = {
            Normal = "LineNr",
          },
        },
      },
      hide = {
        cursorline = true,
        focused_win = true,
        only_win = true,
      }
    }
  },

  {
    "akinsho/toggleterm.nvim",
    enabled = not is_vscode,
    lazy = true,
    event = "VeryLazy",
    opts = {},
    -- config = function (_, opts)
    --   require("toggleterm").setup(opts)
    --
    --   local Terminal  = require("toggleterm.terminal").Terminal
    --   local lazygit = Terminal:new({
    --     cmd = "lazygit",
    --     dir = "git_dir",
    --     direction = "float",
    --     float_opts = {
    --       border = "rounded",
    --     },
    --     -- on_open = function (term)
    --     --   vim.cmd("startinsert!")
    --     --   -- vim.keymap.set("n", "q", "<CMD>close<CR>",
    --     --   --   { noremap = true, silent = true, buffer = term.bufnr })
    --     -- end
    --   })
    --   vim.keymap.set(
    --     "n",
    --     "<leader>g",
    --     function ()
    --       lazygit:toggle()
    --     end,
    --     { desc = "Open lazygit", noremap = true, silent = true }
    --   )
    --   local commit = Terminal:new({
    --     cmd = "lazygit",
    --     dir = "git_dir",
    --     direction = "float",
    --     float_opts = {
    --       border = "rounded",
    --     },
    --     on_open = function (_)
    --       local timer = vim.uv.new_timer()
    --       timer:start(500, 0, vim.schedule_wrap(function()
    --         vim.api.nvim_feedkeys(
    --           vim.api.nvim_replace_termcodes("ac", true, true, true),
    --           "in",
    --           true
    --         )
    --       end))
    --     end
    --   })
    --   vim.keymap.set(
    --     "n",
    --     "<leader>c",
    --     function ()
    --       commit:toggle()
    --     end,
    --     { desc = "Add all changed files and commit them", noremap = true, silent = true }
    --   )
    --   local term = Terminal:new({
    --     direction = "float",
    --     float_opts = {
    --       border = "rounded",
    --     },
    --     on_open = function (_)
    --       vim.cmd("startinsert!")
    --     end
    --   })
    --   vim.keymap.set(
    --     "n",
    --     "<LEADER>t",
    --     function ()
    --       term:toggle()
    --     end,
    --     { desc = "Open terminal", noremap = true, silent = true }
    --   )
    -- end,
    -- dependencies = {
    --   "dinhhuy258/git.nvim",
    -- },
    -- reserved_keys = {
    --   n = {
    --     ["<LEADER>g"] = "Open Lazygit",
    --     ["<LEADER>c"] = "Add all changed files and commit them",
    --     ["<LEADER>t"] = "Open terminal",
    --   }
    -- },
  },

  -- {
  --   "numToStr/FTerm.nvim",
  --   lazy = true,
  --   event = "VeryLazy",
  --   opts = {
  --     ft = "Lazygit",
  --     border = "rounded",
  --     dimentions = {
  --       width = 0.9,
  --       height = 0.9,
  --     },
  --     cmd = "lazygit",
  --     auto_close = true,
  --   },
  --   config = function (_, opts)
  --     require("FTerm").setup(opts)
  --     vim.keymap.set("n", "<LEADER>g", function ()
  --       require("FTerm").toggle()
  --     end, { desc = "Open Lazygit", noremap = true })
  --   end
  -- },

  -- color code highlight in its color
  {
    "norcalli/nvim-colorizer.lua",
    enabled = not is_vscode,
    lazy = true,
    event = "BufEnter",
    opts = {},
  },

  {
    "nvim-lua/plenary.nvim",
    lazy = true,
  },

  {
    "MunifTanjim/nui.nvim",
    lazy = true,
  },

  {
    "simeji/winresizer",
    enabled = not is_vscode,
    lazy = true,
    keys = "<C-e>", -- set to the same value as g:winresizer_start_key
    init = function()
      vim.g.winresizer_start_key = "<C-e>"
    end,
    reserved_keys = {
      n = {
        ["<C-e>"] = "Enable window resize mode",
      },
    },
  },

  {
    "rainbowhxch/accelerated-jk.nvim",
    lazy = true,
    event = "VeryLazy",
    opts = {
      mode = "time_driven",
      enable_deceleration = false,
      acceleration_motions = {},
      acceleration_limit = 100,
      acceleration_table = { 2, 7, 10, 29 },
    },
  },

  {
    "m4xshen/autoclose.nvim",
    lazy = true,
    event = "VeryLazy",
    opts = {},
    reserved_keys = {
      i = {
        ["("] = "Autoclose (",
        ["["] = "Autoclose [",
        ["{"] = "Autoclose {",

        [">"] = "Autoclose >",
        [")"] = "Autoclose )",
        ["]"] = "Autoclose ]",
        ["}"] = "Autoclose }",

        ['"'] = 'Autoclose "',
        ["'"] = "Autoclose '",
        ["`"] = "Autoclose `",
      }
    }
  },


  {
    "terrortylor/nvim-comment",
    name = "nvim_comment",
    lazy = true,
    event = "VeryLazy",
    opts = {
      create_mappings = true,
      line_mapping = "gcc",
      operator_mapping = "gc",
      comment_chunk_text_object = "ic",
    },
    reserved_keys = {
      n = {
        gc = "Toggle comment",
        gcc = "Toggle comment line",
      },
      x = {
        gc = "Toggle comment",
        ic = "Comment text object",
      },
      o = {
        ic = "Comment text object",
      },
    },
  },

  {
    "kylechui/nvim-surround",
    lazy = true,
    event = "VeryLazy",
    opts = {
      keymaps = {
        insert = nil,
        insert_line = nil,
        normal = "ys",
        normal_cur = nil,
        normal_line = nil,
        normal_cur_line = nil,
        visual = nil,
        visual_line = nil,
        delete = "ds",
        change = "cs",
        change_line = nil
      }
    },
    reserved_keys = {
      n = {
        ys = "Yank surround",
        ds = "Delete surround",
        cs = "Change surround",
      },
    },
  },


  {
    "echasnovski/mini.align",
    vertion = false,
    lazy = true,
    event = "VeryLazy",
    opts = {
      mappings = {
        start = "",
        start_with_preview = "ga",
      },
    },
    reserved_keys = {
      x = {
        ga = "Align nodes",
      },
    },
  },

  {
    "kyoh86/wipeout-buffers.nvim",
    lazy = true,
    event = "VeryLazy",
  },

  {
    "Wansmer/treesj",
    lazy = true,
    event = "VeryLazy",
    opts = { use_default_keymaps = false },
  },

  {
    "echasnovski/mini.splitjoin",
    lazy = true,
    event = "VeryLazy",
    opts = {
      mappings = {
        toggle = "",
        split = "",
        join = "",
      }
    }
  },

  {
    "gbprod/substitute.nvim",
    lazy = true,
    event = "VeryLazy",
    opts = {},
  },

  {
    "shellRaining/hlchunk.nvim",
    event = { "BufReadPre", "BufNewFile" },
    opts = {
      chunk = {
        enable = true,
        priority = 15,
        use_tree_sitter = true,
        chars = {
          horizontal_line = "─",
          vertical_line = "│",
          left_top = "╭",
          left_bottom = "╰",
          right_arrow = "─",
        },
        style = {
          { link = "Comment" },
        },
        duration = 0,
        delay = 0,
      },
    },
    config = function (_, opts)
      local BaseMod = require("hlchunk.mods.base_mod")
      function BaseMod:createUsercmd()
        local function underscore_to_camel_case(input)
            local result = input:gsub("(%l)(%w*)_(%w+)", function(first, middle, last)
                return first:upper() .. middle .. last:sub(1, 1):upper() .. last:sub(2)
            end)
            result = result:gsub("^%l", string.upper)
            return result
        end
        vim.api.nvim_create_user_command(
          "EnableHL" .. underscore_to_camel_case(self.meta.name),
          function()
            if not self.conf.enable then
                self:enable()
            end
          end,
          {}
        )
        vim.api.nvim_create_user_command(
          "DisableHL" .. underscore_to_camel_case(self.meta.name),
          function()
            if self.conf.enable then
                self:disable()
            end
          end,
          {}
        )
        vim.api.nvim_create_user_command(
          "ToggleHL" .. underscore_to_camel_case(self.meta.name),
          function()
            if self.conf.enable then
                self:disable()
            else
              self:enable()
            end
          end,
          {}
        )
      end
      require("hlchunk").setup(opts)
    end,
  },

  -- Currently disabled, because it's conflicting with hlchunk
  -- https://github.com/shellRaining/hlchunk.nvim/issues/112#issuecomment-2227170588
  -- maybe fixed soon
  -- {
  --   "kevinhwang91/nvim-hlslens",
  --   enabled = not is_vscode,
  --   lazy = true,
  --   event = "VeryLazy",
  --   config = true,
  -- },

  {
    "smoka7/hop.nvim",
    lazy = true,
    event = "VeryLazy",
    opts = {
      keys = "etovxqpdygfblzhckisuran"
    },
    config = function (_, opts)
      require("hop").setup(opts)
      vim.api.nvim_set_hl(0, "HopUnmatched", { link = "NonText" })
      vim.api.nvim_set_hl(0, "HopNextKey", { link = "DiagnosticInfo" })
      vim.api.nvim_set_hl(0, "HopNextKey1", { link = "DiagnosticWarn" })
      vim.api.nvim_set_hl(0, "HopNextKey2", { link = "DiagnosticInfo" })
    end
  },

  {
    "gbprod/yanky.nvim",
    lazy = true,
    event = "VeryLazy",
    config = true,
  },

  {
    "rmagatti/auto-session",
    enabled = not is_vscode,
    lazy = true,
    event = "VimEnter",
    opts = {
      log_level = "error",
      auto_save_enabled = true,
      auto_restore_enabled = true,
      auto_resstion_create_enabled = true,
      auto_session_suppress_dirs = {
        "~/",
        "~/Downloads",
        "~/Desktop",
        "/",
      },
    },
    config = function(_, opts)
      local auto_session = require("auto-session")
      auto_session.setup(opts)
      -- local id = vim.api.nvim_create_augroup(
      --   "AutoSessionGroup", { clear = true } )
      -- vim.api.nvim_create_autocmd(
      --   { "VimLeavePre" },
      --   {
      --     group = id,
      --     desc = "save session on BufWritePost",
      --     callback = function()
      --       auto_session.SaveSession()
      --     end
      --   }
      -- )
    end,
  },

  -- ref: https://github.com/nvim-treesitter/nvim-treesitter/#supported-languages
  {
    "nvim-treesitter/nvim-treesitter",
    build = ":TSUpdate",
    config = function()
      require("nvim-treesitter.configs").setup({
        ensure_installed = {},
        sync_install = false,
        auto_install = true,
        highlight = {
          enable = true,
          additional_vim_regex_highlighting = false,
        },
        indent = { enable = true },
      })
    end,
  },

  {
    "williamboman/mason.nvim",
    config = function()
      require("configs/mason")
    end,
    dependencies = {
      { "neovim/nvim-lspconfig" },
      { "williamboman/mason-lspconfig.nvim" },
      { "ray-x/lsp_signature.nvim" },
      "nvimdev/lspsaga.nvim",
      "j-hui/fidget.nvim",
      -- {
      --   "~whynothugo/lsp_lines.nvim",
      --   name = "lsp_lines",
      --   url = "https://git.sr.ht/~whynothugo/lsp_lines.nvim",
      --   lazy = true,
      --   opts = {},
      -- },
    },
  },

  {
    "nvimdev/lspsaga.nvim",
    lazy = true,
    dependencies = {
        "nvim-treesitter/nvim-treesitter",
        "nvim-tree/nvim-web-devicons",
    },
    opts = {
      lightbulb = {
        enable = false,
      },
      symbol_in_winbar = {
        enable = false,
      },
      outline = {
        win_position = "center",
        auto_preview = true,
        auto_close = true,
        close_after_jump = true,
        layout = "float",
      },
      definition = {
        keys = {
          quit = "q",
        },
      },
    },
  },

  {
    "j-hui/fidget.nvim",
    lazy = true,
    tag = "legacy",
  },

  {
    "L3MON4D3/LuaSnip",
    lazy = true,
    dependencies = {
      { "rafamadriz/friendly-snippets" },
    },
    build = "make install_jsregexp",
    config = function()
      -- https://github.com/L3MON4D3/LuaSnip/blob/master/DOC.md#transformations
      require("luasnip.loaders.from_vscode").lazy_load()
    end,
  },

  {
    "hrsh7th/nvim-cmp",
    lazy = true,
    event = "BufEnter",
    dependencies = {
      "hrsh7th/cmp-nvim-lsp",
      "hrsh7th/cmp-buffer",
      "hrsh7th/cmp-path",
      "hrsh7th/cmp-cmdline",
      "hrsh7th/cmp-calc",
      "L3MON4D3/LuaSnip",
      "saadparwaiz1/cmp_luasnip",
    },
    config = function()
      require("configs/cmp")
    end,
  },

  {
    "nvim-telescope/telescope.nvim",
    enabled = not is_vscode,
    opts = function ()
      local actions = require("telescope.actions")
      return {
        defaults = {
          file_ignore_patterns = { "node_modules" },
          mappings = {
            n = {
              ["<c-j>"] = actions.move_selection_next,
              ["<c-k>"] = actions.move_selection_previous,
              ["<c-q>"] = actions.close,
              ["<c-v>"] = actions.select_vertical,
              ["<c-s>"] = actions.select_horizontal,
            },
            i = {
              ["<c-j>"] = actions.move_selection_next,
              ["<c-k>"] = actions.move_selection_previous,
              ["<c-q>"] = actions.close,
              ["jj"] = actions.close,
              ["<c-v>"] = actions.select_vertical,
              ["<c-s>"] = actions.select_horizontal,
            },
          },
        },
      }
    end,
    dependencies = {
      "nvim-lua/plenary.nvim",
      "nvim-treesitter/nvim-treesitter",
    },
  },

  {
    "nvim-neo-tree/neo-tree.nvim",
    branch = "v3.x",
    opts = {
      popup_border_style = "rounded",
      enable_git_status = true,
      enable_diagnostics = true,
      default_component_configs = {
        name = {
          use_git_status_colors = true,
        },
        git_status = {
          symbols = {
            added     = "",
            modified  = "",
            deleted   = "",
            renamed   = "",
            untracked = "",
            ignored   = "",
            unstaged  = "",
            staged    = "",
            conflict  = "✖",
          },
        },
        file_size = { enabled = false },
        last_modified = { enabled = false },
        created = { enabled = false },
      },
      window = {
        position = "float",
        mappings = {
          ["<C-q>"] = "cancel",
          qq = "cancel",
        },
      },
      -- event_handlers = {
      --   {
      --     event = "after_render",
      --     handler = function ()
      --       local state = require("neo-tree.sources.manager").get_state("filesystem")
      --       if not require("neo-tree.sources.common.preview").is_active() then
      --         state.config = { use_float = true }
      --         state.commands.preview(state)
      --       end
      --     end
      --   },
      -- },
    },
    config = function (_, opts)
      require("neo-tree").setup(opts)
      -- vim.api.nvim_set_hl(0, "NeoTreeGitAdded", { link = "NeoTreeNormal" })
      -- vim.api.nvim_set_hl(0, "NeoTreeGitDeleted", { link = "NeoTreeNormal" })
      -- vim.api.nvim_set_hl(0, "NeoTreeGitModified", { link = "NeoTreeNormal" })
      -- vim.api.nvim_set_hl(0, "NeoTreeGitConflict", { link = "DiagnosticERRORReverse" })
      -- vim.api.nvim_set_hl(0, "NeoTreeGitRenamed", { link = "NeoTreeNormal" })
      -- vim.api.nvim_set_hl(0, "NeoTreeGitStaged", { link = "NeoTreeNormal" })
      -- vim.api.nvim_set_hl(0, "NeoTreeGitUnstaged", { link = "NeoTreeNormal" })
      -- vim.api.nvim_set_hl(0, "NeoTreeGitUntracked", { link = "NeoTreeNormal" })

      vim.api.nvim_set_hl(0, "NeoTreeFileName", { link = "Comment" })
      vim.api.nvim_set_hl(0, "NeoTreeDirectoryName", { link = "Comment" })
      vim.api.nvim_set_hl(0, "NeoTreeDirectoryIcon", { link = "NeoTreeDirectoryName" })
      vim.api.nvim_set_hl(0, "NeoTreeGitAdded", { link = "Normal" })
      vim.api.nvim_set_hl(0, "NeoTreeGitModified", { link = "DiagnosticInfo" })
      vim.api.nvim_set_hl(0, "NeoTreeGitConflict", { link = "DiagnosticERRORReverse" })
      vim.api.nvim_set_hl(0, "NeoTreeGitRenamed", { link = "NeoTreeGitModified" })
      vim.api.nvim_set_hl(0, "NeoTreeGitStaged", { link = "NeoTreeGitModified" })
      vim.api.nvim_set_hl(0, "NeoTreeGitUnstaged", { link = "NeoTreeGitModified" })
      vim.api.nvim_set_hl(0, "NeoTreeGitUntracked", { link = "NeoTreeGitAdded" })
    end,
    dependencies = {
      "nvim-lua/plenary.nvim",
      "nvim-tree/nvim-web-devicons",
      "MunifTanjim/nui.nvim",
    },
  },

  {
    "folke/noice.nvim",
    event = "VeryLazy",
    opts = {
      presets = {
        bottom_search = false,
        command_palette = true,
        long_message_to_split = true,
        inc_rename = false,
        lsp_doc_border = true,
      },
      lsp = {
        signature = {
          enabled = true,
          opts = {
            size = {
              max_width = 70,
              height = 10,
            },
            scrollbar = false,
          },
        },
      },
    },
    dependencies = {
      "MunifTanjim/nui.nvim",
      "rcarriga/nvim-notify",
      "hrsh7th/nvim-cmp",
    }
  },

  {
    "rcarriga/nvim-notify",
    event = "VeryLazy",
    lazy = true,
    opts = {
      render = "minimal",
      stages = "static",
      timeout = 1500,
    },
    config = function (_, opts)
      local highlight = {
        NotifyERRORBorder = { link = "DiagnosticError" },
        NotifyWARNBorder = { link = "DiagnosticWarn" },
        NotifyINFOBorder = { link = "Comment" },
        NotifyDEBUGBorder = { link = "DiagnosticHint" },
        NotifyTRACEBorder = { link = "DiagnosticHint" },
        NotifyERRORIcon = { link = "DiagnosticError" },
        NotifyWARNIcon = { link = "DiagnosticWarn" },
        NotifyINFOIcon = { link = "Comment" },
        NotifyDEBUGIcon = { link = "DiagnosticHint" },
        NotifyTRACEIcon = { link = "DiagnosticHint" },
        NotifyERRORTitle = { link = "DiagnosticError" },
        NotifyWARNTitle = { link = "DiagnosticWarn" },
        NotifyINFOTitle = { link = "Comment" },
        NotifyDEBUGTitle = { link = "DiagnosticHint" },
        NotifyTRACETitle = { link = "DiagnosticHint" },
      }
      for name, config in pairs(highlight) do
        vim.api.nvim_set_hl(0, name, config)
      end
      require("notify").setup(opts)
    end
  },

  {
    "mattn/emmet-vim",
    lazy = true,
    ft = {
      "html", "css", "sass", "scss", "javascriptreact", "typescriptreact"
    },
    config = function()
      require("configs/emmet")
    end,
  },

  {
    "habamax/vim-godot",
    lazy = true,
    ft = { "gdscript" },
    config = function()
      local id = vim.api.nvim_create_augroup("GDScriptGroup", { clear = true })
      vim.api.nvim_create_autocmd({ "FileType" }, {
        group = id,
        pattern = { "gdscript" },
        callback = function()
          vim.api.nvim_set_hl(0, "Whitespace", { link = "NonText" })
          require("lspconfig").gdscript.setup(require("cmp_nvim_lsp").default_capabilities())
        end,
      })
    end,
  },
  dependencies = {
    "hrsh7th/nvim-cmp",
    "neovim/nvim-lspconfig",
  }

}



local plugins = {}
local reserved_keys = {}
local conflicting_reserved_keys = {}
for _, plugin in ipairs(spec) do
  local plugin_name = plugin[1] or plugin["url"]
  if type(plugin_name) == "string" then
    table.insert(plugins, plugin_name)
    local reserved = plugin["reserved_keys"]
    if reserved ~= nil then
      for mode, keys in pairs(reserved) do
        if reserved_keys[mode] == nil then
          reserved_keys[mode] = {}
        end
        for key, desc in pairs(keys) do
          local already_registered = (
            reserved_keys[mode][key] ~= nil
          )
          local is_overlapping = (
            conflicting_reserved_keys[mode]
            and conflicting_reserved_keys[mode][key] ~= nil
          )
          if not already_registered and not is_overlapping then
            reserved_keys[mode][key] = {
              plugin_name = plugin_name,
              desc = desc,
            }
          else
            if conflicting_reserved_keys[mode] == nil then
              conflicting_reserved_keys[mode] = {}
            end
            if conflicting_reserved_keys[mode][key] == nil then
              conflicting_reserved_keys[mode][key] = {}
            end
            if already_registered then
              table.insert(
                conflicting_reserved_keys[mode][key],
                reserved_keys[mode][key]
              )
              reserved_keys[mode][key] = nil
            end
            table.insert(
              conflicting_reserved_keys[mode][key],
              { plugin_name = plugin_name, desc = desc }
            )
          end
        end
      end
    end
  end
end



return {
  spec = spec,
  plugins = plugins,
  reserved_keys = reserved_keys,
  conflicting_reserved_keys = conflicting_reserved_keys,
}


