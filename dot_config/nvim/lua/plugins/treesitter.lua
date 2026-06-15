return {
  "nvim-treesitter/nvim-treesitter",
  build = ":TSUpdate",
  opts = {
    -- lua, markdown, and vim are bundled with Neovim 0.9+. Installing them
    -- via nvim-treesitter creates an ABI conflict that causes range() nil errors.
    ensure_installed = { "bash", "gitcommit", "gitignore", "go", "gomod", "gosum", "gowork", "toml", "yaml" },
    highlight = { enable = true },
    indent = { enable = true },
  },
  config = function(_, opts)
    require("nvim-treesitter.configs").setup(opts)
  end,
}

