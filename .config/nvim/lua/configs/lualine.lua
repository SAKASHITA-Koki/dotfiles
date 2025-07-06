vim.opt["showmode"] = false

require("lualine").setup({
  options = {
    component_separators = { left = "", right = ""},
    section_separators = { left = "", right = ""},
    always_divide_middle = true,
    colored = false,
    globalstatus = true,
    theme = "auto",
  },
  sections = {
    lualine_a = { "mode" },
    lualine_b = {
      {
        "filename",
        path = 1,
        file_status = true,
        shorting_target = 40,
        symbols = {
          modified = "[+]",
          readonly = "[RO]",
          unnamed = "[No Name]",
          newfile = "[New]",
        }
      },
    },
    lualine_c = {
      {
        function()
          local clients = vim.lsp.get_clients({ bufnr = 0 })
          return #clients > 0 and "" or ""
        end,
        color = { fg = "Normal" },
      },
      {
        "diagnostics",
        colored = true,
        source = { "nvim-lsp" },
      },
      {
        require("noice").api.statusline.mode.get,
        cond = require("noice").api.statusline.mode.has,
        color = { fg = "#89b8c2" },
      },
    },
    lualine_x = {
      {
        "filetype",
        colored = true,
        icon_only = false,
        icon = { align = "right" },
      }
    },
    lualine_y = {
      { "progress" },
      { "location" }
    },
    lualine_z = { "branch" }
  },
  -- inactive_sections = {
  --   lualine_a = {},
  --   lualine_b = {},
  --   lualine_c = { "filename" },
  --   lualine_x = { "location" },
  --   lualine_y = {},
  --   lualine_z = {}
  -- },
  tabline = {
    lualine_a = {},
    lualine_b = {
      {
        "buffers",
        mode = 0,
        symbols = {
          modified = "[+]",
          alternate_file = "",
        },
      }
    },
    lualine_c = {},
    lualine_x = {},
    lualine_y = { "tabs" },
    lualine_z = {}
  }
})

