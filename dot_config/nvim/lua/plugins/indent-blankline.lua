return {
  "lukas-reineke/indent-blankline.nvim",
  main = "ibl",
  opts = {
    indent = { char = "│" },
    scope = { enabled = true },
  },
  config = function(_, opts)
    require("ibl").setup(opts)

    vim.api.nvim_set_hl(0, "ExtraWhitespace", { bg = "Red" })
    vim.fn.matchadd("ExtraWhitespace", [[\s\+$]])
  end,
}
