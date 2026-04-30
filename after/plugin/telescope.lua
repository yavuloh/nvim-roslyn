
local telescope = require 'telescope'

telescope.setup({
  defaults = {
    -- config_key = value,
    prompt_prefix = "   ",
    selection_caret = " ",
    entry_prefix = " ",
    sorting_strategy = "ascending",
    layout_config = {
      horizontal = {
        prompt_position = "top",
        -- preview_width = 0.55,
      },
      -- width = 0.87,
      -- height = 0.80,
    },
    mappings = {
      n = {
        ["q"] = require("telescope.actions").close
      },
    },
    file_ignore_patterns = {
      '%__virtual.cs$',
      '^node_modules[/\\]',
      '[/\\]node_modules[/\\]',
      'lazy-lock.json',
      '.git/',
      '.cache',
      'bin',
      'obj',
      '.angular/',
      '.vs/',
      '*.dll'
    }
  }
})

pcall(telescope.load_extension, 'fzf')
pcall(telescope.load_extension, 'ui-select')

local builtin = require 'telescope.builtin'

vim.keymap.set('n', '<leader>sa', '<cmd>Telescope find_files follow=true no_ignore=true hidden=true<CR>', { desc = "Search find all files" })
vim.keymap.set('n', '<leader>sb', builtin.buffers, { desc = 'Search buffers', silent = true })
vim.keymap.set('n', '<leader>sc', builtin.command_history, { desc = ' Search history commands' })
vim.keymap.set('n', '<leader>sd', builtin.diagnostics, { desc = 'Search diagnostics', silent = true })
vim.keymap.set('n', '<leader>sk', builtin.keymaps, { desc = 'Search keymaps', silent = true })
vim.keymap.set('n', '<leader>sf', builtin.find_files, { desc = 'Search files', silent = true })
vim.keymap.set('n', '<leader>sg', builtin.live_grep, { desc = 'Search live grep', silent = true })
vim.keymap.set('n', '<leader>sh', builtin.help_tags, { desc = 'Search help tags', silent = true })
vim.keymap.set('n', '<leader>ss', builtin.search_history, { desc = 'Search history', silent = true })

vim.keymap.set('n', '<leader>sx', function()
    vim.api.nvim_exec2("delm! | delm A-Z0-9", {})
    vim.api.nvim_exec2("wshada!", {});
  end,
  { desc = 'Search and clear marks', silent = true }
)

vim.keymap.set('n', '<leader>sw', builtin.grep_string, { desc = 'Search word' })
vim.keymap.set('n', '<leader>sz', builtin.current_buffer_fuzzy_find, { desc = 'Search find in current buffer', silent = true })
vim.keymap.set('n', '<leader>sB', builtin.git_branches, { desc = 'Search git branches', silent = true })

vim.keymap.set('n', '<leader>s/', function()
    builtin.live_grep {
      grep_open_files = true,
      prompt_title = 'Live Grep in Open Files',
    }
  end,
  { desc = 'Search live grep in Open Files' }
)

