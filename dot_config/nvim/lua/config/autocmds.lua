vim.api.nvim_create_autocmd("BufWritePre", {
  pattern = { "*.go", "*.tf" },
  callback = function()
    vim.lsp.buf.format({ async = false })
  end,
})
