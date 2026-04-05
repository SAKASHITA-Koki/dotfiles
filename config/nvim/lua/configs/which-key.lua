local telescope = require('telescope.builtin')

local map = {
  coding = {
    { mode = "n", prefix = "<LEADER>d" },
    r = { vim.lsp.buf.rename, "Rename" },
    d = { telescope.lsp_definitions, "Go to definition" },
    i = { telescope.lsp_implementations, "Go to implementation" },
    t = { telescope.lsp_type_definitions, "Go to type definition" },
    R = { telescope.lsp_references, "List references" },
    f = { telescope.lsp_workspace_symbols, "Find symbol" }
  }
}


local format = function (maps)
  local t = {}
  for group_name, mappings in pairs(maps) do
    local group_mode = mappings[1]["mode"] or { "n" }
    local prefix = mappings[1]["prefix"]
    if prefix == nil then
      error("which-key prefix required for " .. group_name)
    end
    -- local group = {
    --   mode = group_mode,
    --   { prefix, group = group_name }
    -- }
    table.insert(t, { prefix, group = group_name })
    for key_body, mapping in pairs(mappings) do
      if type(key_body) == "string" then
        local key = prefix .. key_body
        local rhs = mapping[1]
        if rhs == nil then
          error("which-key " .. key .. " requires rhs value")
        end
        local desc = mapping[2]
        if desc == nil then
          error("which-key " .. key .. " requires its description")
        end
        local mode = mapping["mode"] or group_mode
        local cond = mapping["cond"]
        local hidden = mapping["hidden"]
        local icon = mapping["icon"]
        local proxy = mapping["proxy"]
        local expand = mapping["expand"]
        table.insert(t, {
          key,
          rhs,
          desc = desc,
          mode = mode,
          cond = cond,
          hidden = hidden,
          icon = icon,
          proxy = proxy,
          expand = expand,
        })
      end
    end
    -- table.insert(t, group)
  end
  return t
end


local wk = require("which-key")
wk.add(format(map))

