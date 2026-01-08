local create_command = vim.api.nvim_create_user_command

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

