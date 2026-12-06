_:
{
  module-nvim.init = ''
    vim.diagnostic.config({
      virtual_text = {
        prefix = "",
        format = function (diagnostic)
          return diagnostic.message:gsub("%.+$", "")
        end
      },
      signs = {
        text = {
          [vim.diagnostic.severity.ERROR] = "",
          [vim.diagnostic.severity.WARN]  = "",
          [vim.diagnostic.severity.INFO]  = "",
          [vim.diagnostic.severity.HINT]  = "",
        },
      },
      float = {
        source = false,
        header = false,
        prefix = function(diagnostic, _, _)
          return "  ", "DiagnosticFloating" .. ({
            [vim.diagnostic.severity.ERROR] = "Error",
            [vim.diagnostic.severity.WARN]  = "Warn",
            [vim.diagnostic.severity.INFO]  = "Info",
            [vim.diagnostic.severity.HINT]  = "Hint",
          })[diagnostic.severity]
        end,
        suffix = "",
        format = function(diagnostic)
          local message = diagnostic.message:gsub("%.+$", "")
          if diagnostic.code then
            local code = diagnostic.code
            return string.format("%s [%s] ", message, code)
          end
          return string.format("%s ", message)
        end,
      },
      severity_sort = true,
    })
  '';
}
