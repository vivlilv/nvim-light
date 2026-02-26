return {
  "hedyhli/outline.nvim",
  cmd = { "Outline", "OutlineOpen" },

  keys = {
    { "<leader>o", "<cmd>Outline<CR>", desc = "Symbols Outline" },
  },

  config = function()
    require("outline").setup({})
  end,
}
