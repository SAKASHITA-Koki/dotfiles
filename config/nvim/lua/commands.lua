local create_command = vim.api.nvim_create_user_command


create_command(
  "BufferDelete",
  function ()
    local current_buf = vim.api.nvim_get_current_buf()
    if vim.bo[current_buf].modified then
      local choice = vim.fn.confirm("Save changes?", "&Yes\n&No\n&Cancel")
      if choice == 1 then vim.cmd("write")
      elseif choice == 3 then return end
    end
    local listed_bufs = vim.tbl_filter(function(buf)
      return vim.bo[buf].buflisted and vim.api.nvim_buf_is_valid(buf)
    end, vim.api.nvim_list_bufs())
    local listed_bufs_count = #listed_bufs
    local tab_count = #vim.api.nvim_list_tabpages()
    require("mini.bufremove").delete(0, true)
    if listed_bufs_count <= 1 and tab_count > 1 then
      vim.cmd("tabclose")
    end
  end,
  {})


create_command(
  "ClearBuffers",
  function ()
    require("close_buffers").delete({ type = "all" })
    local tab_count = #vim.api.nvim_list_tabpages()
    if  tab_count > 1 then
      vim.cmd("tabclose")
    end
  end,
  {})


create_command(
  "StopLSP",
  function()
    for _, client in pairs(vim.lsp.get_active_clients()) do
      client.stop()
    end
  end,
  {})


create_command(
  "Commit",
  function (opts)
    local file = vim.api.nvim_buf_get_name(0)
    local msg = opts.args
    os.execute(string.format("git add '%s' && git commit -m '%s'", file, msg))
  end,
  { nargs = 1 })


create_command(
  "GoNextHunk",
  function ()
    require("gitsigns").nav_hunk("next", {
      wrap = true,
      navigation_message = false,
      preview = false,
      target = "all"
    })
  end,
  {})


create_command(
  "GoPrevHunk",
  function ()
    require("gitsigns").nav_hunk("prev", {
      wrap = true,
      navigation_message = false,
      preview = false,
      target = "all"
    })
  end,
  {})


create_command(
  "SwitchCase",
  function(opts)
    local args = opts.args
    if not args or args == "" then
      print("Error: Argument is required")
      return
    end

    local lower_args = string.lower(args)
    local textcase = require("textcase")

    if string.find(lower_args, "snake", 1, true) then
      textcase.current_word("to_snake_case")
    elseif string.find(lower_args, "kebab", 1, true) then
      textcase.current_word("to_dash_case")
    elseif string.find(lower_args, "constant", 1, true) then
      textcase.current_word("to_constant_case")
    elseif string.find(lower_args, "camel", 1, true) then
      textcase.current_word("to_camel_case")
    elseif string.find(lower_args, "pascal", 1, true) then
      textcase.current_word("to_pascal_case")
    else
      textcase.current_word("to_" .. lower_args .. "_case")
    end
  end,
  { nargs = 1 })
