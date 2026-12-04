local builtin, actions, action_state

local function nmap(lhs, rhs, desc)
  vim.keymap.set('n', lhs, rhs, { desc = desc })
end

local function toggle_picker(picker_fn, opts)
  opts = vim.tbl_extend('force', {}, opts or {})
  local base_title = opts.prompt_title
  local is_find_files = (picker_fn == builtin.find_files)
  local show_hidden = opts.hidden or false

  if not is_find_files then
    opts.additional_args = function()
      return show_hidden and { '--hidden' } or {}
    end
  end

  local function open()
    if base_title then
      opts.prompt_title = show_hidden and (base_title .. ' (Hidden)') or base_title
    end
    if is_find_files then
      opts.hidden = show_hidden
    end
    picker_fn(opts)
  end

  local user_attach = opts.attach_mappings
  opts.attach_mappings = function(prompt_bufnr, map)
    if user_attach then
      user_attach(prompt_bufnr, map)
    end

    if not base_title then
      base_title = action_state.get_current_picker(prompt_bufnr).prompt_title or 'Search'
    end

    local function toggle_hidden()
      opts.default_text = action_state.get_current_line()
      show_hidden = not show_hidden
      actions.close(prompt_bufnr)
      open()
    end

    for _, mode in ipairs({ 'i', 'n' }) do
      map(mode, '<C-h>', toggle_hidden, { desc = 'Toggle hidden files' })
    end

    return true
  end

  open()
end

-- Replicates `:Gitsigns blame` -> `D` (Diff commit against its parent)
local function gitsigns_diff_commit(prompt_bufnr, gs_actions)
  local entry = action_state.get_selected_entry()
  actions.close(prompt_bufnr)

  if entry and entry.value then
    gs_actions.diff(entry.value, nil, { commit = true })
  end
end

local function grep_word(expr)
  return function()
    toggle_picker(builtin.grep_string, { search = vim.fn.expand(expr) })
  end
end

return {
  src = 'https://github.com/nvim-telescope/telescope.nvim',
  priority = 10,
  version = 'v0.2.2',
  config = function()
    local telescope = require('telescope')
    builtin = require('telescope.builtin')
    actions = require('telescope.actions')
    action_state = require('telescope.actions.state')

    telescope.setup {
      defaults = {
        file_ignore_patterns = {
          '%.git/',
          'node_modules'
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
        git_commits = {
          attach_mappings = function()
            local ok, gs_actions = pcall(require, 'gitsigns.actions')
            if ok and type(gs_actions.diff) == 'function' then
              actions.select_default:replace(function(prompt_bufnr)
                gitsigns_diff_commit(prompt_bufnr, gs_actions)
              end)
            end
            return true
          end,
        },
      },
    }
    pcall(telescope.load_extension, 'fzf')
    nmap('<leader>ff', function()
      toggle_picker(builtin.find_files, { prompt_title = 'Find Files' })
    end, 'Find files')
    nmap('<leader>ft', builtin.colorscheme, 'Select colorscheme')
    nmap('<C-p>', builtin.git_files, 'Find git files')
    nmap('<leader>fw', grep_word('<cword>'), 'Grep word under cursor')
    nmap('<leader>fW', grep_word('<cWORD>'), 'Grep WORD under cursor')
    nmap('<leader>fs', function()
      toggle_picker(builtin.live_grep, { max_results = 5000 })
    end, 'Live grep')
    nmap('<leader>ne', function()
      builtin.find_files({ cwd = vim.fn.stdpath('config') })
    end, 'Find Neovim config files')
    nmap('<leader>vh', builtin.help_tags, 'Search help tags')
    nmap('<leader>fc', builtin.git_commits, 'Find git commits')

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
