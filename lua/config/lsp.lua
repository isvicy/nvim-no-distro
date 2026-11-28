vim.lsp.config('vtsls', {
  settings = {
    vtsls = {
      autoUseWorkspaceTsdk = true,
    },
  },
})
vim.lsp.config('harper_ls', {
  filetypes = { 'markdown' },
})
vim.lsp.config('clangd', {
  cmd = {
    'clangd',
    '--background-index',
    '--clang-tidy',
    '--header-insertion=iwyu',
    '--completion-style=detailed',
    '--fallback-style=llvm',
  },
})

vim.lsp.enable('gopls')
vim.lsp.enable('golangci_lint_ls')
vim.lsp.enable('lua_ls')
vim.lsp.enable('nil_ls')
vim.lsp.enable('docker_language_server')
vim.lsp.enable('bashls')
vim.lsp.enable('terraformls')
vim.lsp.enable('rust_analyzer')
vim.lsp.enable('clangd')
vim.lsp.enable('zls')
vim.lsp.enable('ty')
vim.lsp.enable('harper_ls') -- Grammar checker for Markdown
vim.lsp.enable('yamlls')
vim.lsp.enable('vtsls')
vim.lsp.enable('biome')
vim.lsp.enable('cssls')
vim.lsp.enable('html')
vim.lsp.enable('jsonls')
vim.lsp.enable('tailwindcss')
vim.lsp.enable('protols')

vim.diagnostic.config({
  virtual_lines = false, -- Disable virtual lines completely
  underline = false,
  virtual_text = false,
  float = {
    show_header = false,
    format = function(diagnostic)
      if diagnostic.code then
        return string.format('%s(%s) - %s', diagnostic.source, diagnostic.code, diagnostic.message)
      end
      return string.format('%s - %s', diagnostic.source, diagnostic.message)
    end,
  },
})
