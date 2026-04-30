local map = vim.keymap.set

-- [ Normal Model: (n) ]

map('n', ';', ':', { desc = 'Command mode', nowait = true })

-- Clear highlights on search when pressing <Esc> in normal mode
--
-- See `:help hlsearch`
map('n', '<Esc>', '<cmd>nohlsearch<CR>')

map('n', '<C-s>', "<cmd>w<CR>", { desc = 'General save file' })
map('n', '<C-c>', "<cmd>%y+<CR>", { desc = 'General copy whole file' })

map('n', '<C-h>', "<C-w>h", { desc = 'switch window left' })
map('n', '<C-l>', "<C-w>l", { desc = 'switch window right' })
map('n', '<C-j>', "<C-w>j", { desc = 'switch window down' })
map('n', '<C-k>', "<C-w>k", { desc = 'switch window up' })

-- Diagnostic keymaps
map('n', '<leader>q', vim.diagnostic.setloclist, { desc = 'Open diagnostics quickfix list' })
map('n', '<leader>df', vim.diagnostic.open_float, { desc = 'Lsp cursor diagnostic' });
map('n', '[d',
  function()
    vim.diagnostic.jump({ count = -1, float = true })
  end, { desc = 'LSP: Previous diagnostic' })
map('n', ']d',
  function()
    vim.diagnostic.jump({ count = 1, float = true })
  end, { desc = 'LSP: Next diagnostic' })

-- [ Insert Mode: (i) ]
map('i', 'jk', '<Esc>', { desc = 'Escape insert mode', nowait = true })

map('i', '<C-b>', '<ESC>^i', { desc = 'Move beginning of line' })
map('i', '<C-e>', '<End>', { desc = 'Move end of line' })
map('i', '<C-h>', '<Left>', { desc = 'Move left' })
map('i', '<C-l>', '<Right>', { desc = 'Move right' })
map('i', '<C-j>', '<Down>', { desc = 'Move down' })
map('i', '<C-k>', '<Up>', { desc = 'Move up' })

--  [ Visual Mode: (i) ]

map('v', '>gv', 'ident', { desc = 'Indent text', nowait = true })
map('v', '<gv', '<<', { desc = 'Unindent text', nowait = true })

-- [ Visual Block: (x) ]

-- move text with J and k
vim.keymap.set("x", "J", ":m '>+1<CR>gv=gv")
vim.keymap.set("x", "K", ":m '<-2<CR>gv=gv")
