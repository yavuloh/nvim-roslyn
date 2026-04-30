
require 'options'

local githubUri = function(uri)
  return 'https://github.com/' .. uri
end

vim.pack.add({
  { src = githubUri('nvim-lua/plenary.nvim') },
  -- ripgrep: is required for live_grep and grep_string and is the first priority for find_files.
  { src = githubUri('BurntSushi/ripgrep') },
  { src = githubUri('sharkdp/fd')}
})

-- @ui
vim.pack.add({
  { src = githubUri('nvim-tree/nvim-web-devicons') },
  { src = githubUri('folke/which-key.nvim')  }
})

vim.pack.add({
  { src = githubUri('williamboman/mason.nvim') },

  { src = githubUri('nvim-telescope/telescope-fzf-native.nvim') },
  { src = githubUri('nvim-telescope/telescope-ui-select.nvim') },
  { src = githubUri('nvim-telescope/telescope.nvim') },

  { src = githubUri('saghen/blink.cmp'), version = vim.version.range("*") }
})

vim.pack.add({
  { src = githubUri('seblj/roslyn.nvim') }
})

require 'diagnostic'
require 'mappings'
