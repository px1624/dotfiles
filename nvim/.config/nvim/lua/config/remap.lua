-- clear highlights on search when pressing <Esc> in normal mode
-- see `:help hlsearch`
vim.keymap.set('n', '<Esc>', '<cmd>nohlsearch<CR>', { desc = 'Clear search highlights' })

-- window movement
-- see `:help wincmd` for a list of all window commands
vim.keymap.set('n', '<C-h>', '<C-w><C-h>', { desc = 'Move focus to the left window' })
vim.keymap.set('n', '<C-l>', '<C-w><C-l>', { desc = 'Move focus to the right window' })
vim.keymap.set('n', '<C-j>', '<C-w><C-j>', { desc = 'Move focus to the lower window' })
vim.keymap.set('n', '<C-k>', '<C-w><C-k>', { desc = 'Move focus to the upper window' })

vim.keymap.set('n', '<leader>pv', vim.cmd.Ex, { desc = 'Open netrw' })

-- move text in chunks in visual mode
vim.keymap.set('v', 'J', ':m \'>+1<CR>gv=gv', { desc = 'Move selected chunk down'})
vim.keymap.set('v', 'K', ':m \'<-2<CR>gv=gv', { desc = 'Move selected chunk up'})

-- side scrolling
vim.keymap.set({ 'n', 'v' }, '<M-h>', '5zh', { desc = 'Scroll left' })
vim.keymap.set({ 'n', 'v' }, '<M-l>', '5zl', { desc = 'Scroll right' })

-- move smoothly when lines are wrapped, acts normally when wrap is off
local opts = { expr = true, silent = true }
vim.keymap.set({ 'n', 'v' }, 'j', 'v:count == 0 ? \'gj\' : \'j\'', opts)
vim.keymap.set({ 'n', 'v' }, 'k', 'v:count == 0 ? \'gk\' : \'k\'', opts)
vim.keymap.set({ 'n', 'v' }, '0', 'v:count == 0 ? \'g0\' : \'0\'', opts)
vim.keymap.set({ 'n', 'v' }, '^', 'v:count == 0 ? \'g^\' : \'^\'', opts)
vim.keymap.set({ 'n', 'v' }, '$', 'v:count == 0 ? \'g$\' : \'$\'', opts)

-- concat line below
vim.keymap.set('n', 'J', 'mzJ`z', { desc = 'Concat line below' })
-- page up/down with centering
vim.keymap.set('n', '<C-d>', '<C-d>zz', { desc = 'Page down and center' })
vim.keymap.set('n', '<C-u>', '<C-u>zz', { desc = 'Page up and center' })
vim.keymap.set('n', 'n', 'nzzzv', { desc = 'Search next and center' })
vim.keymap.set('n', 'N', 'Nzzzv', { desc = 'Search prev and center' })

vim.keymap.set('n', 'Q', '<nop>', { desc = 'No-op' })

-- exit terminal mode
vim.keymap.set('t', '<Esc><Esc>', '<C-\\><C-n>', { desc = 'Exit terminal mode' })
