-- wrap texts
vim.wo.wrap = true
vim.wo.linebreak = true
vim.wo.breakindent = true

-- never insert hard line breaks
vim.bo.textwidth = 0

local undo = 'setlocal textwidth< wrap< linebreak< breakindent<'
if vim.b.undo_ftplugin then
  vim.b.undo_ftplugin = vim.b.undo_ftplugin .. ' | ' .. undo
else
  vim.b.undo_ftplugin = undo
end
