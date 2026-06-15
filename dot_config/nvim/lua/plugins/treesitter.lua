return {
  "nvim-treesitter/nvim-treesitter",
  branch = "main",
  build = ":TSUpdate",
  opts = {
    -- lua, markdown, and vim are bundled with Neovim 0.9+ so are excluded here.
    ensure_installed = { "bash", "gitcommit", "gitignore", "go", "gomod", "gosum", "gowork", "toml", "yaml" },
  },
  config = function(_, opts)
    require("nvim-treesitter").setup(opts)
  end,
}
