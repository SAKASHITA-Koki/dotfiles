vim.opt["showmode"] = false



local fg = string.format("#%06x", vim.api.nvim_get_hl(0, { name = "Conceal" }).fg)

local function get_diagnostic_icons()
    local config = vim.diagnostic.config()
    local icons = { error = "", warn = "", info = "", hint = "" }
    if config and config.signs and type(config.signs.text) == "table" then
        local raw_text = config.signs.text
        local severity = vim.diagnostic.severity
        local function format(type)
            local icon = raw_text[severity[type]]
            return icon and (icon .. " ") or ""
        end
        icons.error = format("ERROR")
        icons.warn  = format("WARN")
        icons.info  = format("INFO")
        icons.hint  = format("HINT")
    end
    return icons
end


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
    lualine_b = { },
    lualine_c = {
      {
        "diagnostics",
        colored = true,
        source = { "nvim-lsp" },
        symbols = get_diagnostic_icons(),
      },
      {
        require("noice").api.statusline.mode.get,
        cond = require("noice").api.statusline.mode.has,
      },
    },
    lualine_x = {
      {
        function()
          if vim.bo.filetype == "gdscript" then
            local clients = vim.lsp.get_clients({ bufnr = 0 })
            -- return #clients > 0 and "" or ""
            return #clients > 0 and "" or ""
          end
          return ""
        end,
        color = { fg = fg },
      },
      {
        "filetype",
        colored = true,
        icon_only = false,
        icon = { align = "left" },
        color = { fg = fg },
      },
    },
    lualine_y = { },
    lualine_z = { }
  },
  tabline = {
    lualine_a = { },
    lualine_b = {
      {
        "buffers",
        mode = 0,
        symbols = {
          modified = " ",
          alternate_file = "",
        },
      }
    },
    lualine_c = { },
    lualine_x = { },
    lualine_y = { "tabs" },
    lualine_z = { }
  }
})

