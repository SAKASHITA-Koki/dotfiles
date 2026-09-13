local is_vscode = vim.g.vscode


local spec = {

  {
    "cocopon/iceberg.vim",
    lazy = false,
    priority = 1000,
    enabled = not is_vscode and true,
    config = function()
      require("configs/iceberg")
    end,
  },

  {
    "webhooked/kanso.nvim",
    lazy = false,
    priority = 1000,
    enabled = not is_vscode and false,
    opts = {},
    config = function (_, opts)
      require("kanso").setup(opts)
      vim.api.nvim_command("colo kanso-zen")
    end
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

  {
    "akinsho/bufferline.nvim",
    version = "*",
    lazy = true,
    event = "VeryLazy",
    opts = {
      options = {
        mode = { "buffers", "tabs" },
        tab_size = 0,
        max_name_length = 12,
        max_prefix_length = 8,
        truncate_names = false,
        enforce_regular_tabs = false,
        diagnostics = "nvim_lsp",
        show_buffer_icons = true,
        color_icons = false,
        -- get_element_icon = function(element)
        --   local icon, hl = require('nvim-web-devicons').get_icon_by_filetype(element.filetype, { default = false })
        --   local bufnr = vim.fn.bufnr(element.path)
        --   if bufnr == vim.api.nvim_get_current_buf() then
        --     return icon, hl
        --   else
        --     return icon, "BufferLineBuffer"
        --   end
        -- end,
        show_buffer_close_icons = false,
        show_close_icon = false,
        move_wraps_at_ends = true,
        modified_icon = "",
        indicator = { style = "none" },
        name_formatter = function(buf)
          local name = buf.name:gsub("%.%a+$", "")
          if name == "" then
            name = buf.name
          end
          if vim.api.nvim_buf_get_option(buf.bufnr, 'modified') then
            return name .. " "
          end
          return name
        end,
        separator_style = { "", "" },
        left_trunc_marker = "◀",
        right_trunc_marker = "▶",
      },
      highlights = {
        fill = {
          bg = { attribute = "bg", highlight = "TablineFill" },
        },
        background = {
          bg = { attribute = "bg", highlight = "TablineFill" },
        },
        buffer_selected = {
          bg = { attribute = "bg", highlight = "CursorLine" },
          italic = false,
        },
        indicator_visible = { link = "BufferLineBufferVisible" },
        indicator_selected = { link = "BufferLineBufferSelected" },
        diagnostic_selected = { italic = false },
        hint = { link = "DiagnosticVirtualTextHint" },
        hint_selected = { italic = false },
        hint_diagnostic_selected = { italic = false },
        info = { link = "DiagnosticVirtualTextInfo" },
        info_selected = { italic = false },
        info_diagnostic_selected = { italic = false },
        warning = { link = "DiagnosticVirtualTextWarn" },
        warning_selected = { italic = false },
        warning_diagnostic_selected = { italic = false },
        error = { link = "DiagnosticVirtualTextError" },
        error_selected = { italic = false },
        error_diagnostic_selected = { italic = false },
        modified = { link = "BufferLineBackground" },
        modified_visible = { link = "BufferLineBufferVisible" },
        modified_selected = { link = "BufferLineBufferSelected" },
        duplicate = { italic = false },
        duplicate_visible = {
          bg = { attribute = "bg", highlight = "BufferLineBufferVisible" },
          italic = false,
        },
        duplicate_selected = {
          bg = { attribute = "bg", highlight = "CursorLine" },
          italic = false,
        },
        tab = {
          fg = { attribute = "fg", highlight = "BufferLineBackground" },
          bg = { attribute = "bg", highlight = "BufferLineBufferVisible" },
          bold = false,
        },
        tab_selected = {
          fg = { attribute = "fg", highlight = "BufferLineBufferSelected" },
          bg = { attribute = "bg", highlight = "CursorLine" },
          bold = true,
        },
      }
    },
    dependencies = { "nvim-tree/nvim-web-devicons" },
  },

  {
    "tiagovla/scope.nvim",
    config = true,
  },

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
      diff_opts = {
        internal = true,
        linematch = 60,
      },
      preview_config = {
        relative = "cursor",
        anchor = "SW",
        row = 0,
        col = 1,
      },
    },
    config = function (_, opts)
      require("gitsigns").setup(opts)
      local add = vim.api.nvim_get_hl(0, { name = "GitSignsAdd", link = false })
      local delete = vim.api.nvim_get_hl(0, { name = "GitSignsDelete", link = false })
      vim.api.nvim_set_hl(0, "GitSignsAddPreview",    { fg = add.fg,    bg = "NONE" })
      vim.api.nvim_set_hl(0, "GitSignsDeletePreview", { fg = delete.fg, bg = "NONE" })
      vim.api.nvim_set_hl(0, "GitSignsAddInline",     { fg = add.fg,    bg = "NONE" })
      vim.api.nvim_set_hl(0, "GitSignsDeleteInline",  { fg = delete.fg, bg = "NONE" })
    end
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
        -- "notify" default zindex is 50
        zindex = 49,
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
    opts = {
      highlights = {
        FloatBorder = { link = "FloatBorder" },
      },
    },
  },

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
    keys = "<C-r>", -- set to the same value as g:winresizer_start_key
    init = function()
      vim.g.winresizer_start_key = "<C-r>"
    end,
    reserved_keys = {
      n = {
        ["<C-r>"] = "Enable window resize mode",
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
    "nvim-mini/mini.align",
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
    "nvim-mini/mini.bufremove",
    lazy = true,
    event = "VeryLazy",
    version = false,
  },

  {
    "kazhala/close-buffers.nvim",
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
    "nvim-mini/mini.splitjoin",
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
    "h3pei/case-dial.nvim",
    lazy = true,
    event = "VeryLazy",
    opts = {},
  },

  {
    "johmsalas/text-case.nvim",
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
          -- left_top = "╭",
          -- left_bottom = "╰",
          left_top = "┌",
          left_bottom = "└",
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

  {
    "folke/flash.nvim",
    lazy = true,
    event = "VeryLazy",
    opts = {
      modes = {
        char = {
          enabled = false,
        },
      },
    },
  },

  {
    "rmagatti/auto-session",
    enabled = not is_vscode,
    opts = {
      log_level = "error",
      suppressed_dirs = {
        "~/",
        "~/Downloads",
        "~/Desktop",
        "/",
      },
      close_filetypes_on_save = {
        "checkhealth",
        "help",
      },
      args_allow_single_directory = false,
      args_allow_files_auto_save = false,
      purge_after_minutes = 144000,
    },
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
        indent = {
          enable = true,
          disable = { "gdscript" },
        },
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
      "nvimdev/lspsaga.nvim",
      "j-hui/fidget.nvim",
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
        show_file = false,
        color_mode = true,
      },
      outline = {
        win_position = "right",
        auto_preview = true,
        auto_close = true,
        detail = false,
        close_after_jump = true,
        layout = "normal",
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
      require("luasnip.loaders.from_vscode").lazy_load({
        paths = {
          vim.fn.getcwd() .. "/.vscode",
        },
      })
    end,
  },

  {
    "hrsh7th/nvim-cmp",
    lazy = true,
    event = "VeryLazy",
    dependencies = {
      "hrsh7th/cmp-nvim-lsp",
      "hrsh7th/cmp-buffer",
      "hrsh7th/cmp-path",
      "hrsh7th/cmp-cmdline",
      "hrsh7th/cmp-calc",
      "L3MON4D3/LuaSnip",
      "saadparwaiz1/cmp_luasnip",
      "onsails/lspkind.nvim",
    },
    opts = function ()
      local should_complete = function()
        local position = vim.fn.getcharpos('.')
        local row = position[2]
        local col = position[3]
        if col == 0 or col == 1 then
          return false
        else
          local line = vim.api.nvim_buf_get_lines(0, row - 1, row, true)[1]
          local cursor_char = line:sub(col-1, col-1)
          local is_white_space = cursor_char:match('%s') ~= nil
          return not is_white_space
        end
      end

      local cmp = require("cmp")
      local luasnip = require('luasnip')
      local lspkind = require('lspkind')

      vim.api.nvim_set_hl(0, "CmpItemAbbrMatch", { link = "Special" })

      return {
        performance = {
          max_view_entries = 10,
        },

        snippet = {
          expand = function(args)
            luasnip.lsp_expand(args.body)
          end,
        },

        window = {
          completion = cmp.config.window.bordered({
            scrollbar = false,
            side_padding = 1,
          }),
          documentation = cmp.config.window.bordered({
            scrollbar = false,
            side_padding = 1,
          }),
        },

        formatting = {
          fields = { "abbr", "icon" },
          format = lspkind.cmp_format({
            maxwidth = {
              abbr = 30,
            },
            ellipsis_char = '...',
            show_labelDetails = false,
            before = function (_, vim_item)
              vim_item.icon = " " .. vim_item.icon
              return vim_item
            end
          })
        },

        mapping = {
          ["<ESC>"] = cmp.mapping.abort(),
          -- Accept currently selected item.
          -- Set `select` to `false` to only confirm explicitly selected items.
          ["<CR>"] = cmp.mapping.confirm({ select = false }),
          ["<Tab>"] = cmp.mapping(function(fallback)
              if should_complete() then
                if cmp.visible() then
                  cmp.select_next_item()
                elseif luasnip.expand_or_jumpable() then
                  luasnip.expand_or_jump()
                else
                  cmp.complete()
                end
              else
                fallback()
              end
            end, { 'i', 's' }),
          ["<S-Tab>"] = cmp.mapping(function(fallback)
              if cmp.visible() then
                cmp.select_prev_item()
              elseif luasnip.expand_or_jumpable(-1) then
                luasnip.expand_or_jump(-1)
              else
                fallback()
              end
            end, { 'i', 's' }),
        },

        sources = cmp.config.sources({
          { name = "nvim_lsp", max_item_count = 5, },
          { name = "luasnip", max_item_count = 5, },
          { name = "buffer", max_item_count = 5, },
        }),
      }
    end,
  },

  {
    "nvim-telescope/telescope.nvim",
    enabled = not is_vscode,
    opts = function ()
      local actions = require("telescope.actions")
      local action_state = require('telescope.actions.state')
      local telescope_custom_actions = {}

      function telescope_custom_actions._multiopen(prompt_bufnr, open_cmd)
        local picker = action_state.get_current_picker(prompt_bufnr)
        local num_selections = #picker:get_multi_selection()
        if not num_selections or num_selections <= 1 then
            actions.add_selection(prompt_bufnr)
        end
        actions.send_selected_to_qflist(prompt_bufnr)
        vim.cmd("cfdo " .. open_cmd)
      end
      function telescope_custom_actions.multi_selection_open_vsplit(prompt_bufnr)
        telescope_custom_actions._multiopen(prompt_bufnr, "vsplit")
      end
      function telescope_custom_actions.multi_selection_open_split(prompt_bufnr)
        telescope_custom_actions._multiopen(prompt_bufnr, "split")
      end
      function telescope_custom_actions.multi_selection_open_tab(prompt_bufnr)
        telescope_custom_actions._multiopen(prompt_bufnr, "tabe")
      end
      function telescope_custom_actions.multi_selection_open(prompt_bufnr)
        telescope_custom_actions._multiopen(prompt_bufnr, "edit")
      end
      local yank_import_action = function(prompt_bufnr)
        local selection = action_state.get_selected_entry()
        if not selection or not selection.path then return end
        if vim.fn.fnamemodify(selection.path, ":e") ~= "gd" then return end
        local target_file = selection.path .. ".uid"
        if vim.fn.filereadable(target_file) == 1 then
          local content = table.concat(vim.fn.readfile(target_file), "\n")
          vim.fn.setreg('"', content)
          vim.fn.setreg('+', content)
          print("Yanked: " .. content)
          actions.close(prompt_bufnr)
        else
          print("Not found: " .. target_file)
        end
      end
      return {
        defaults = {
          file_ignore_patterns = {
            "node_modules",
            "^addons/",
            ".gd.uid$",
          },
          prompt_prefix = " ",
          selection_caret = "⏵ ",
          multi_icon = "⏵ ",
          mappings = {
            n = {
              ["<c-j>"] = actions.move_selection_next,
              ["<c-k>"] = actions.move_selection_previous,
              ["<c-q>"] = actions.close,
              ["<c-v>"] = actions.select_vertical,
              ["<c-s>"] = actions.select_horizontal,
              ["<cr>"] = telescope_custom_actions.multi_selection_open,
              ["<c-u>"] = yank_import_action,
            },
            i = {
              ["<c-j>"] = actions.move_selection_next,
              ["<c-k>"] = actions.move_selection_previous,
              ["<c-q>"] = actions.close,
              ["<c-v>"] = actions.select_vertical,
              ["<c-s>"] = actions.select_horizontal,
              ["<cr>"] = telescope_custom_actions.multi_selection_open,
              ["<C-d>"] = actions.delete_buffer,
              ["<C-n>"] = function (prompt_bufnr)
                require("telescope.actions").close(prompt_bufnr)
                require("neo-tree.command").execute({ action = "focus", reveal = true })
              end,
              ["<c-u>"] = yank_import_action,
            },
          },
          -- winborder="single" emulation
          borderchars = { "─", "│", "─", "│", "┌", "┐", "┘", "└" },
        },
      }
    end,
    config = function (_, opts)
      require("telescope").setup(opts)
      vim.api.nvim_set_hl(0, "TelescopeBorder", { link = "FloatBorder" })
    end,
    dependencies = {
      "nvim-lua/plenary.nvim",
      "nvim-treesitter/nvim-treesitter",
      "nvim-neo-tree/neo-tree.nvim",
    },
  },

  {
    "nvim-neo-tree/neo-tree.nvim",
    branch = "v3.x",
    opts = {
      popup_border_style = "",
      enable_git_status = true,
      enable_diagnostics = true,
      default_component_configs = {
        name = {
          use_git_status_colors = true,
        },
        modified = {
          symbol = "",
          highlight = "Comment",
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
      commands = {
        yank_uid = function (state)
          local node = state.tree:get_node()
          if node.type ~= "file" or vim.fn.fnamemodify(node.path, ":e") ~= "gd" then
            return
          end
          local target_file = node.path .. ".uid"
          if vim.fn.filereadable(target_file) == 1 then
            local content = table.concat(vim.fn.readfile(target_file), "\n")
            vim.fn.setreg('"', content)
            vim.fn.setreg('+', content)
            print("Yanked: " .. content)
            require("neo-tree.command").execute({ action = "close" })
          else
            print("Not found: " .. target_file)
          end
        end
      },
      window = {
        position = "float",
        mappings = {
          ["<C-q>"] = "cancel",
          qq = "cancel",
          ["<C-n>"] = function ()
            require("neo-tree.command").execute({ action = "close" })
            require("telescope.builtin").find_files()
          end,
          ["u"] = "yank_uid",
        },
      },
      filesystem = {
        filtered_items = {
          hide_by_pattern = {
            "*.gd.uid"
          },
          show_hidden_count = false,
        },
      },
    },
    config = function (_, opts)
      require("neo-tree").setup(opts)
      local custom = {
        { "NeoTreeFileName",      "Comment" },
        { "NeoTreeDirectoryName", "Comment" },
        { "NeoTreeDirectoryIcon", "NeoTreeDirectoryName" },
        { "NeoTreeGitAdded",      "GitGutterAdd" },
        { "NeoTreeGitModified",   "GitGutterChange" },
        { "NeoTreeGitConflict",   "DiagnosticERRORReverse" },
        { "NeoTreeGitDeleted",    "GitGutterDelete" },
        { "NeoTreeGitRenamed",    "NeoTreeGitModified" },
        { "NeoTreeGitStaged",     "NeoTreeGitModified" },
        { "NeoTreeGitUnstaged",   "NeoTreeGitModified" },
        { "NeoTreeGitUntracked",  "NeoTreeGitAdded" },
        { "NeoTreeDotfile",       "Comment" },
        { "NeoTreeMessage",       "NonText" },
      }
      for _, hl in ipairs(custom) do
        local child, parent = hl[1], hl[2]
        local parent_hl = vim.api.nvim_get_hl(0, { name = parent, link = false })
        local highlight = {
          fg = parent_hl.fg or "NONE",
          bold = parent_hl.bold or false,
          bg = "NONE",
        }
        vim.api.nvim_set_hl(0, child, highlight)
      end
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
      views = {
        popup = {
          buf_options = {
            bufhidden = "wipe",
            buflisted = false,
          },
        },
        cmdline_popup = {
          border = {
            style = "single",
          },
        },
      },
      routes = {
        {
          filter = {
            event = "msg_show",
            cmdline = "^:.?map",
          },
          view = "popup",
        },
        {
          filter = {
            event = "msg_show",
            cmdline = "^:hi",
          },
          view = "popup",
        },
        {
          filter = {
            event = "msg_show",
            cmdline = "^:ls",
          },
          view = "popup",
        },
        {
          filter = {
            event = "msg_show",
            find = "written$",
          },
          opts = { skip = true },
        },
        {
          filter = {
            event = "msg_show",
            cmdline = "^:lua print(.*)",
          },
          view = "popup",
        },
      },
      cmdline = {
        enabled = true,
        view = "cmdline_popup",
        opts = { position = "50%" },
        format = {
          cmdline = { pattern = "^:", icon = "⏵", lang = "vim" },
        },
      },
      presets = {
        bottom_search = false,
        command_palette = true,
        long_message_to_split = true,
        inc_rename = false,
        lsp_doc_border = true,
      },
      lsp = {
        signature = {
          enabled = false,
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
    config = function (_, opts)
      require("noice").setup(opts)
      local highlight_map = {
        { "NoiceCmdlineIcon", { link = "FloatBorder" } },
        { "NoiceCmdlinePopupBorder", { link = "FloatBorder" } },
        { "NoiceCmdlineIconSearch", { link = "FloatBorder" } },
        { "NoiceCmdlinePopupBorderSearch", { link = "FloatBorder" } },
        { "NoiceVirtualText", { link = "Comment" } },
      }
      for _, highlight in ipairs(highlight_map) do
        local name, config = highlight[1], highlight[2]
        vim.api.nvim_set_hl(0, name, config)
      end
    end,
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
      on_open = function (win)
        -- https://github.com/rcarriga/nvim-notify/issues/60
        vim.api.nvim_win_set_config(win, { border = vim.o.winborder })
      end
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
          local clients = vim.lsp.get_clients({ bufnr = 0 })
          if #clients == 0 then
            vim.lsp.enable("gdscript")
          end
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


