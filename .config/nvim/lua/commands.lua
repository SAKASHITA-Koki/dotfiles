local create_command = vim.api.nvim_create_user_command

create_command("StopLSP", function()
  for _, client in pairs(vim.lsp.get_active_clients()) do
    client.stop()
  end
end, {})
