local function lsp_status()
  local clients = vim.lsp.get_clients({ bufnr = 0 })
  if #clients == 0 then return '' end
  local names = {}
  for _, client in ipairs(clients) do
    table.insert(names, client.name)
  end
  return ' ' .. table.concat(names, ', ')
end

return {
  src = 'https://github.com/nvim-lualine/lualine.nvim',
  priority = 10,
  config = function()
    local ll = require('lualine')
    ll.setup {
      options = {
        theme = 'catppuccin-mocha',
      },
      sections = {
        lualine_a = {
          {
            'mode',
            fmt = function(str) return str:sub(1, 1) end,
          }
        },
        lualine_c = {
          {
            'filename',
            path = 1,
          }
        },
        lualine_x = { 'encoding', lsp_status, 'filetype' },
      }
    }
  end
}
