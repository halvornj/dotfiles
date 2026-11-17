vim.g.mapleader = " "
vim.keymap.set("n", "<leader>pv", vim.cmd.Ex)

-- Built-in since 0.11: K, grn, gra, grr, gri, gO, <C-s> (insert), [d / ]d, <C-w>d
vim.api.nvim_create_autocmd('LspAttach', {
  callback = function(args)
    local map = function(mode, lhs, rhs, desc)
      vim.keymap.set(mode, lhs, rhs, { buffer = args.buf, desc = desc })
    end
    local tb = require('telescope.builtin')
    map('n', 'gd', tb.lsp_definitions, 'Go to definition')
    map('n', 'gD', vim.lsp.buf.declaration, 'Go to declaration')
    map('n', 'gy', tb.lsp_type_definitions, 'Go to type definition')
    map('n', 'grr', tb.lsp_references, 'References')
    map('n', 'gri', tb.lsp_implementations, 'Implementations')
    map('n', '<leader>ws', tb.lsp_dynamic_workspace_symbols, 'Workspace symbols')
    map('n', '<leader>cf', function() vim.lsp.buf.format({ async = true }) end, 'Format buffer')
    map('n', '<leader>th', function()
      vim.lsp.inlay_hint.enable(not vim.lsp.inlay_hint.is_enabled({ bufnr = args.buf }), { bufnr = args.buf })
    end, 'Toggle inlay hints')
  end,
})
