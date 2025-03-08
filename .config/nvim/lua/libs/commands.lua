local M = {}


M.toggleCharAtEndOfLine = function (char)
  char = char or ","
  local row, col = table.unpack(vim.api.nvim_win_get_cursor(0))
  local line = vim.api.nvim_buf_get_lines(0, row - 1, row, false)[1]
  local pattern = vim.pesc(char) .. "$"

  if line:match(pattern) then
    line = line:gsub(pattern, "")
  else
    line = line .. char
  end

  vim.api.nvim_buf_set_lines(0, row - 1, row, false, { line })
  vim.api.nvim_win_set_cursor(0, { row, col })
end


return M
