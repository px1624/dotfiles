return {
  src = 'https://github.com/lewis6991/gitsigns.nvim',
  config = function()
    local gs = require('gitsigns')
    gs.setup {
        on_attach = function(bufnr)
    local gitsigns = require('gitsigns')

    local function map(mode, l, r, opts)
      opts = opts or {}
      opts.buffer = bufnr
      vim.keymap.set(mode, l, r, opts)
    end

    -- Navigation
    map('n', ']c', function()
      if vim.wo.diff then
        vim.cmd.normal({']c', bang = true})
      else
        gitsigns.nav_hunk('next')
      end
    end,
    { desc = 'Move to next [c]hange/hunk' })

    map('n', '[c', function()
      if vim.wo.diff then
        vim.cmd.normal({'[c', bang = true})
      else
        gitsigns.nav_hunk('prev')
      end
    end,
    { desc = 'Move to prev [c]hange/hunk' })

    -- Actions
    map('n', '<leader>hs', gitsigns.stage_hunk, { desc = 'Hunk stage' })
    map('n', '<leader>hr', gitsigns.reset_hunk, { desc = 'Hunk reset' })

    map('v', '<leader>hs', function()
      gitsigns.stage_hunk({ vim.fn.line('.'), vim.fn.line('v') })
    end,
    { desc = 'Hunk stage' })

    map('v', '<leader>hr', function()
      gitsigns.reset_hunk({ vim.fn.line('.'), vim.fn.line('v') })
    end,
    { desc = 'Hunk reset' })

    map('n', '<leader>hS', gitsigns.stage_buffer, { desc = 'Buffer stage' })
    map('n', '<leader>hR', gitsigns.reset_buffer, { desc = 'Buffer reset' })
    map('n', '<leader>hp', gitsigns.preview_hunk, { desc = 'Hunk preview' })
    map('n', '<leader>hi', gitsigns.preview_hunk_inline, { desc = 'Hunk preview inline' })

    map('n', '<leader>hb', function()
      gitsigns.blame_line({ full = true })
    end,
    { desc = 'Blame line' })

    map('n', '<leader>hd', gitsigns.diffthis, { desc = 'Buffer diff' })

    map('n', '<leader>hD', function()
      gitsigns.diffthis('~')
    end,
    { desc = 'Buffer diff against HEAD~' })

    map('n', '<leader>hQ', function() gitsigns.setqflist('all') end, { desc = 'Send all hunks to quickfix list' })
    map('n', '<leader>hq', gitsigns.setqflist, { desc = 'Send buffer hunks to quickfix list' })

    -- Toggles
    map('n', '<leader>tb', gitsigns.toggle_current_line_blame, { desc = 'Toggle current line blame' })
    map('n', '<leader>tw', gitsigns.toggle_word_diff, { desc = 'Toggle word diff' })

    -- Text object
    map({'o', 'x'}, 'ih', gitsigns.select_hunk, { desc = 'Select hunk' })
  end
    }
  end
}
