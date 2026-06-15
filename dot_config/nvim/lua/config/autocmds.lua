local augroup = vim.api.nvim_create_augroup("user_autocmds", { clear = true })

vim.api.nvim_create_autocmd("BufWritePre", {
  group = augroup,
  pattern = { "*.go", "*.tf" },
  callback = function()
    vim.lsp.buf.format({ async = false })
  end,
})
