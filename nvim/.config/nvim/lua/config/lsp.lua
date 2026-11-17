-- Applies to every server
vim.lsp.config('*', {
  capabilities = require('cmp_nvim_lsp').default_capabilities(),
})

-- Names come from nvim-lspconfig's lsp/ folder
vim.lsp.enable({ 'lua_ls', 'rust_analyzer', 'roslyn_ls' })

vim.diagnostic.config({
  virtual_text = true, -- off by default since 0.11; without it you only get signs
  severity_sort = true,
  float = { border = 'rounded', source = true },
})
