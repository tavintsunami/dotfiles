return {
  {
    "romus204/go-tagger.nvim",
    ft = "go",
    config = function()
      require("go-tagger").setup({
        skip_private = true,
        casing = "snake_case",
      })
    end,
    keys = {
      { "<leader>at", ":AddGoTags<CR>", mode = "v", desc = "Add Go struct tags", silent = true },
      { "<leader>rt", ":RemoveGoTags<CR>", mode = "v", desc = "Remove Go struct tags", silent = true },
    },
  },
}
