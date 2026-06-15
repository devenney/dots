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
    vim.api.nvim_create_autocmd("BufWinEnter", {
      callback = function()
        if vim.bo.buftype == "" and vim.w.extra_ws_match == nil then
          vim.w.extra_ws_match = vim.fn.matchadd("ExtraWhitespace", [[\s\+$]])
        end
      end,
    })
  end,
}
