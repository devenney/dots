return {
  "MeanderingProgrammer/render-markdown.nvim",
  dependencies = {
    "nvim-treesitter/nvim-treesitter",
    "echasnovski/mini.icons",
  },
  ft = { "markdown" },
  opts = {
    code = {
      -- Show the language name and icon header above each fenced code block.
      language_name = true,
      language_icon = true,
    },
  },
  keys = {
    {
      "<leader>tm",
      "<cmd>RenderMarkdown toggle<cr>",
      desc = "Toggle markdown render",
    },
  },
}
