return {
  src = 'https://github.com/lewis6991/gitsigns.nvim',
  priority = 10,
  config = function()
    local gs = require('gitsigns')
    gs.setup {
      current_line_blame = true,
      on_attach = function(bufnr)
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
            gs.nav_hunk('next')
          end
        end,
        { desc = 'Move to next [c]hange/hunk' })

        map('n', '[c', function()
          if vim.wo.diff then
            vim.cmd.normal({'[c', bang = true})
          else
            gs.nav_hunk('prev')
          end
        end,
        { desc = 'Move to prev [c]hange/hunk' })

        -- Actions
        map('n', '<leader>hs', gs.stage_hunk, { desc = 'Hunk stage' })
        map('n', '<leader>hr', gs.reset_hunk, { desc = 'Hunk reset' })

        map('v', '<leader>hs', function()
          gs.stage_hunk({ vim.fn.line('.'), vim.fn.line('v') })
        end,
        { desc = 'Hunk stage' })

        map('v', '<leader>hr', function()
          gs.reset_hunk({ vim.fn.line('.'), vim.fn.line('v') })
        end,
        { desc = 'Hunk reset' })

        map('n', '<leader>hS', gs.stage_buffer, { desc = 'Buffer stage' })
        map('n', '<leader>hR', gs.reset_buffer, { desc = 'Buffer reset' })
        map('n', '<leader>hp', gs.preview_hunk, { desc = 'Hunk preview' })
        map('n', '<leader>hi', gs.preview_hunk_inline, { desc = 'Hunk preview inline' })

        map('n', '<leader>hb', function()
          gs.blame_line({ full = true })
        end,
        { desc = 'Blame line' })

        map('n', '<leader>hB', gs.blame, { desc = 'Blame buffer' })

        map('n', '<leader>hd', gs.diffthis, { desc = 'Buffer diff' })

        map('n', '<leader>hD', function()
          gs.diffthis('~')
        end,
        { desc = 'Buffer diff against HEAD~' })

        map('n', '<leader>hQ', function() gs.setqflist('all') end,
        { desc = 'Send all hunks to quickfix list' })
        map('n', '<leader>hq', gs.setqflist, { desc = 'Send buffer hunks to quickfix list' })

        -- Toggles
        map('n', '<leader>tb', gs.toggle_current_line_blame, { desc = 'Toggle current line blame' })
        map('n', '<leader>tw', gs.toggle_word_diff, { desc = 'Toggle word diff' })

        -- Text object
        map({'o', 'x'}, 'ih', gs.select_hunk, { desc = 'Select hunk' })
      end
    }
  end
}
