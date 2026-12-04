return {
  src = 'https://github.com/nvim-telescope/telescope.nvim',
  priority = 10,
  version = 'v0.2.2',
  config = function()
    local telescope = require('telescope')
    local builtin = require('telescope.builtin')
    local action_state = require('telescope.actions.state')
    local actions = require('telescope.actions')

    local function toggle_picker(picker_fn, opts)
      opts = vim.tbl_extend('force', {}, opts or {})
      local base_title = opts.prompt_title
      local is_find_files = (picker_fn == builtin.find_files)
      local show_hidden = opts.hidden or false

      -- Cache additional_args once if it's a grep picker
      if not is_find_files then
        opts.additional_args = function()
          return show_hidden and { '--hidden' } or {}
        end
      end

      local user_attach = opts.attach_mappings

      opts.attach_mappings = function(prompt_bufnr, map)
        if user_attach then
          user_attach(prompt_bufnr, map)
        end

        if not base_title then
          local picker = action_state.get_current_picker(prompt_bufnr)
          base_title = picker.prompt_title or "Search"
        end

        local function toggle_hidden()
          opts.default_text = action_state.get_current_line()
          show_hidden = not show_hidden
          actions.close(prompt_bufnr)

          opts.prompt_title = show_hidden and (base_title .. ' (Hidden)') or base_title
          if is_find_files then
            opts.hidden = show_hidden
          end

          picker_fn(opts)
        end

        map('i', '<C-h>', toggle_hidden, { desc = 'toggle_hidden' } )
        map('n', '<C-h>', toggle_hidden, { desc = 'toggle_hidden' } )

        return true
      end

      -- Initial state setup before first open
      opts.prompt_title = show_hidden and (base_title .. ' (Hidden)') or base_title
      if is_find_files then
        opts.hidden = show_hidden
      end

      picker_fn(opts)
    end

    telescope.setup {
      defaults = {
        file_ignore_patterns = {
          '%.git/',
          'node_modeules'
        },
        path_display = {
          truncate = 3,
          filename_first = {
            reverse_directories = false
          }
        },
      },
      pickers = {
        git_files = { recurse_submodules = true },
        colorscheme = { enable_preview = true },
      },
    }
    telescope.load_extension('fzf')
    vim.keymap.set('n', '<leader>ff', function()
      toggle_picker(builtin.find_files, { base_title = 'Find Files' })
    end, { desc = 'Find files' })
    vim.keymap.set('n', '<leader>sch', builtin.colorscheme, { desc = 'Select colorscheme' })
    vim.keymap.set('n', '<C-p>', builtin.git_files, { desc = 'Find git files' })
    vim.keymap.set('n', '<leader>fw', function()
      local word = vim.fn.expand('<cword>')
      toggle_picker(builtin.grep_string, { search = word })
    end, { desc = 'Grep word under cursor' })
    vim.keymap.set('n', '<leader>fW', function()
      local word = vim.fn.expand('<cWORD>')
      toggle_picker(builtin.grep_string, { search = word })
    end, { desc = 'Grep WORD under cursor' })
    vim.keymap.set('n', '<leader>fs', function()
      toggle_picker(builtin.live_grep, { max_results = 5000 })
    end, { desc = 'Live grep' })
    vim.keymap.set('n', '<leader>ne', function()
      builtin.find_files{ cwd = vim.fn.stdpath('config') }
    end, { desc = 'Find Neovim config files' })
    vim.keymap.set('n', '<leader>vh', builtin.help_tags, { desc = 'Search help tags' })

    -- disable autocomplete on telescope prompt
    vim.api.nvim_create_autocmd('FileType', {
      desc = 'Turn off autocomplete on telescope prompt',
      pattern = 'TelescopePrompt',
      group = vim.api.nvim_create_augroup('plugin: telescope no autocomplete', { clear = true }),
      callback = function()
        vim.bo.autocomplete = false
      end,
    })
  end
}
