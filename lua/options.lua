-- Set <space> as the leader key
-- See `:help mapleader`
-- NOTE: Must happen before plugins are loaded (otherwise wrong leader will be used)
vim.g.mapleader = ' '
vim.g.maplocalleader = ' '

-- Set to true if you have Nerd Font installed and selected in the terminal
vim.g.have_nerd_font          = true

-- netrw
vim.g.netrw_liststyle         = 1 -- Use the long listing view
vim.g.netrw_sort_by           = "name" -- Sort files by size
vim.g.netrw_winsize           = 30
vim.g.netrw_liststyle         = 3
vim.g.netrw_banner            = 0
vim.g.netrw_localcopydircmd   = "cp -r"

-- disable netrw
-- vim.g.loaded_netrwPlugin = 1

vim.schedule(function()
  vim.o.clipboard = 'unnamedplus'
end)

vim.opt.termguicolors = true

vim.o.mouse           = 'a'
vim.o.undofile        = true -- Save undo history

vim.o.number          = true -- Make line numbers default
vim.o.numberwidth     = 2
vim.o.relativenumber  = true -- Make relative numbers default
vim.o.laststatus      = 3
vim.o.showmode        = false
vim.o.splitkeep       = 'screen'
vim.o.ruler           = false

vim.o.cursorline      = true -- Show which line your cursor is on
vim.o.cursorlineopt   = 'number'
vim.o.scrolloff = 3 -- Minimal number of screen lines to keep above and below the cursor

vim.o.ignorecase      = true -- Case-insensitive searching UNLESS \C or one or more capital letters in the search term
vim.o.smartcase       = true

vim.o.signcolumn      = 'yes' -- Keep signcolumn on by default
vim.o.inccommand      = 'split' -- Preview substitutions live, as you type!
vim.o.winborder       = 'rounded'

-- Configure how new splits should be opened
vim.o.splitbelow      = true
vim.o.splitright      = true

-- Indenting
vim.o.breakindent     = true -- Enable break indent
vim.o.expandtab       = true
vim.o.shiftwidth      = 2
vim.o.smartindent     = true
vim.o.tabstop         = 2
vim.o.softtabstop     = 2
vim.o.wrap            = true

vim.o.updatetime      = 250 -- interval for writing swap file to disk
vim.o.timeoutlen      = 300 -- Decrease mapped sequence wait time

-- if performing an operation that would fail due to unsaved changes in the buffer (like `:q`),
-- instead raise a dialog asking if you wish to save the current file(s)
-- See `:help 'confirm'`
vim.o.confirm = true

-- autocomplete
-- https://www.reddit.com/r/neovim/comments/1mglgn4/simple_native_autocompletion_with_autocomplete/
--vim.o.complete = ".,o" -- use buffer and omnifunc
-- vim.o.autocomplete = true
vim.o.completeopt     = "fuzzy,menuone,noselect,popup" -- add 'popup' for docs (sometimes)
vim.o.pumheight       = 7

-- Sets how neovim will display certain whitespace characters in the editor.
--  See `:help 'list'`
--  and `:help 'listchars'`
--
--  Notice listchars is set using `vim.opt` instead of `vim.o`.
--  It is very similar to `vim.o` but offers an interface for conveniently interacting with tables.
--   See `:help lua-options`
--   and `:help lua-options-guide`
vim.o.list = true
vim.opt.listchars     = { tab = '» ', trail = '·', nbsp = '␣' }

vim.opt.fillchars     = { eob = " " }
vim.opt.completeopt   = {'menu', 'menuone', 'noinsert', 'noselect'}

-- 1. manual: Folds are defined and manipulated manually using specific commands.
-- 2. indent: Folds are automatically created based on the indentation level of lines, 
-- a popular choice for structured code.
-- 3. syntax: Folds are defined by syntax highlighting rules, often provided by language-specific plugins.
-- 4. expr: Folds are defined by a user-specified expression.
-- 5. marker: Folds are defined by special markers inserted into the text.
-- 6.diff: Folds are created for unchanged text in diff mode.
--opt.foldmethod = 'indent'
vim.opt.foldmethod    = 'manual'
-- opt.foldlevel = 99 -- Start with all folds open
vim.opt.foldnestmax   = 4 -- Limit fold nesting dept

-- go to previous/next line with h,l,left arrow and right arrow
-- when cursor reaches end/beginning of line
vim.opt.whichwrap:append '<>[]hl'

vim.opt.wildignore:append {
  '**/node_modules/**',
  '**/.git/**',
  '**/.vs/**',
  '**/bin/**',
  '**/obj/**',
  '**/TestResults/**'
}

-- 1. manual: Folds are defined and manipulated manually using specific commands.
-- 2. indent: Folds are automatically created based on the indentation level of lines, 
-- a popular choice for structured code.
-- 3. syntax: Folds are defined by syntax highlighting rules, often provided by language-specific plugins.
-- 4. expr: Folds are defined by a user-specified expression.
-- 5. marker: Folds are defined by special markers inserted into the text.
-- 6.diff: Folds are created for unchanged text in diff mode.
--opt.foldmethod = 'indent'
vim.opt.foldmethod = 'manual'
vim.opt.foldlevel = 99 -- Start with all folds open
vim.opt.foldnestmax = 4 -- Limit fold nesting dept

vim.opt.shortmess:append 'sI'  -- disable nvim intro

local is_windows = vim.fn.has "win32" ~= 0
local sep = is_windows and "\\" or "/"
local delim = is_windows and ";" or ":"
vim.env.PATH = table.concat({ vim.fn.stdpath "data", "mason", "bin" }, sep) .. delim .. vim.env.PATH

