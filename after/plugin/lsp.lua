
local builtin = require 'telescope.builtin'
local autocmd = vim.api.nvim_create_autocmd
local augroup = vim.api.nvim_create_augroup

local lsp_capabilities = vim.lsp.protocol.make_client_capabilities()

lsp_capabilities = vim.tbl_deep_extend('force', lsp_capabilities, {
  workspace = {
    didChangeWatchedFiles = {
      dynamicRegistration = false,
    },
  },
  textDocument = {
    foldingRange = {
      dynamicRegistration = false,
      lineFoldingOnly = true
    },
    completion = {
      completionItem = {
        documentationFormat = { 'markdown', 'plaintext' },
        snippetSupport = true,
        preselectSupport = true,
        insertReplaceSupport = true,
        labelDetailsSupport = true,
        deprecatedSupport = true,
        commitCharactersSupport = true,
        tagSupport = { valueSet = { 1 } },
        resolveSupport = {
          properties = {
            'documentation',
            'detail',
            'additionalTextEdits',
          },
        }
      }
    }
  }
})

autocmd('LspAttach', {
  desc = 'LSP attach',
  group = augroup('lsp-attach', { clear = true }),
  callback = function(args)
    local bufnr = args.buf
    local client = vim.lsp.get_client_by_id(args.data.client_id)

    if client == nil then
      return
    end

    -- para testes
    -- vim.notify("LSP Attached: " .. client.name .. " | client id: " .. client.id .. " | buffer: " .. bufnr, vim.log.levels.INFO, { Title = "LSP Attach" })

    -- DBuffer diagnostics
    vim.keymap.set('n', 'K', vim.lsp.buf.hover, { buffer = bufnr, desc = 'LSP: Hover documentation' })
    vim.keymap.set('i', '<C-k>', vim.lsp.buf.signature_help, { buffer = bufnr, desc = 'LSP: Signature help' })
    vim.keymap.set({ 'n', 'x' }, 'ga', vim.lsp.buf.code_action, { buffer = bufnr, desc = 'LSP: Go to code action' })

    if client.server_capabilities.declarationProvider then
      vim.keymap.set('n', 'gD', vim.lsp.buf.declaration, { buffer = bufnr, desc = 'LSP: Go to declaration' })
    end

    vim.keymap.set('n', 'gd', vim.lsp.buf.definition, { buffer = bufnr, desc = 'LSP: Go to definition' })
    vim.keymap.set('n', 'grn', vim.lsp.buf.rename, { buffer = bufnr, desc = 'Rename' })

    --
    vim.keymap.set('n', 'grr', builtin.lsp_references, { buffer = bufnr, desc = 'Go to references'} )
    vim.keymap.set('n', 'gri', builtin.lsp_implementations, { buffer = bufnr, desc = 'Go to implementations'} )
    vim.keymap.set('n', 'grd', builtin.lsp_definitions, { buffer = bufnr, desc = 'Go to definitions'} )
    vim.keymap.set('n', 'grt', builtin.lsp_type_definitions, { buffer = bufnr, desc = 'Go to type definition'} )
    vim.keymap.set('n', 'g0', builtin.lsp_document_symbols, { buffer = bufnr, desc = 'Open document symbols'} )
    vim.keymap.set('n', 'gW', builtin.lsp_dynamic_workspace_symbols, { buffer = bufnr, desc = 'Open workspace symbols'} )

    if client.server_capabilities.inlayHintProvider then
      vim.lsp.inlay_hint.enable(true, { bufnr = bufnr })
    end

    -- The following two autocommands are used to highlight references of the
    -- word under your cursor when your cursor rests there for a little while.
    --    See `:help CursorHold` for information about when this is executed
    -- When you move your cursor, the highlights will be cleared (the second autocommand).
    if client.server_capabilities.documentHighlightProvider then
      local highlight_augroup = augroup('LspHighlight', { clear = false })

      autocmd({ "CursorHold", "CursorHoldI" }, {
        buffer = args.buf,
        group = highlight_augroup,
        callback = vim.lsp.buf.document_highlight,
      })

      autocmd({ "CursorMoved", "CursorMovedI" }, {
        buffer = args.buf,
        group = highlight_augroup,
        callback = vim.lsp.buf.clear_references,
      })

      autocmd("LspDetach", {
        group = highlight_augroup,
        buffer = args.buf,
        callback = function(args2)
          vim.lsp.buf.clear_references()
          vim.api.nvim_clear_autocmds { group = highlight_augroup, buffer = args2.buf }
        end,
      })
    end

    if client.server_capabilities.codeLensProvider then
      vim.lsp.codelens.enable(false, { bufnr = bufnr })
    end

  end
})

vim.lsp.config('*', {
  capabilities = lsp_capabilities,
  on_init = function(client, _)

    if client == nil then
      return
    end

    if client:supports_method('textDocument/semanticTokens') then
      client.server_capabilities.semanticTokensProvider = nil
    end
  end
})

-- dotnet
vim.lsp.enable('roslyn')
