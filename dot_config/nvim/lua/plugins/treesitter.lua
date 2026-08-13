return {
  "nvim-treesitter/nvim-treesitter",
  branch = "main",
  build = ":TSUpdate",
  config = function()
    require("nvim-treesitter").setup()

    -- On the main branch `ensure_installed` in setup() is a no-op; parsers
    -- (and their queries) must be installed explicitly via install().
    require("nvim-treesitter").install({
      "bash",
      "gitcommit",
      "gitignore",
      "go",
      "gomod",
      "gosum",
      "gowork",
      "markdown",
      "markdown_inline",
      "toml",
      "yaml",
    })

    -- The main branch does not auto-enable highlighting; start it per buffer
    -- for any filetype that has a parser available.
    vim.api.nvim_create_autocmd("FileType", {
      callback = function(args)
        pcall(vim.treesitter.start, args.buf)
      end,
    })
  end,
}
