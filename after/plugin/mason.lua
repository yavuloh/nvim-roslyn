
require('mason').setup({
  PATH = 'skip',
  run_on_start = true,
  max_concurrent_installers = 10,
  integrations = {
    ['mason-lspconfig'] = false,
    ['mason-null-ls'] = false,
    ['mason-nvim-dap'] = false,
  },
  -- registros para funcionar com roslyn plugin
  registries = {
    "github:Crashdummyy/mason-registry",
    "github:mason-org/mason-registry"
  },
  ensure_installed =  {
    'angular-language-server',
    'azure-pipelines-language-server',
    'css-lsp',
    -- 'clangd',
    -- 'clang-format',
    -- 'codelldb',
    -- 'cpplint',
    -- 'cpptools',
    'eslint-lsp',
    'eslint_d',
    'html-lsp',
    'jsonlint',
    'json-lsp',
    'lua-language-server',
    'netcoredbg',
    -- 'prettierd',
    -- 'rustywind',
    'roslyn',
    'stylua',
    -- 'selene', -- INFO: lua linter
    'sql-formatter',
    'sqlfluff',
    'sqls',
    'tailwindcss-language-server',
    'typescript-language-server',
    'zls'
  },
  ui = {
    icons = {
      package_pending = ' ',
      package_installed = ' ',
      package_uninstalled = ' ',
    },
  }
})

--
-- Mason Install 
--
vim.api.nvim_create_user_command('MasonInstallAll', function()
  local registry = require('mason-registry')
  local settings = require('mason.settings')
  local opened = false
  local packages = settings.current.ensure_installed or {}

  if #packages == 0 then
      vim.notify('Mason não contém pacotes a serem instalados', vim.log.levels.WARN)
      return
  end

  for _, name in ipairs(packages) do
    local ok, pkg = pcall(registry.get_package, name)

    if not ok then
      vim.notify(
          ('Mason o pacote não existe: %s'):format(name),
          vim.log.levels.WARN
      )
    elseif pkg:is_installed() then
      vim.notify(
          ('Mason o pacote já instalado: %s'):format(name),
          vim.log.levels.INFO
      )
    else
      if not opened then
          opened = true
          vim.cmd("Mason")
      end
      pkg:install()

    end
  end

end, { desc = 'Instala todos os pacotes definidos no Mason', })

