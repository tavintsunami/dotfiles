return {
  {
    "stevearc/conform.nvim",
    opts = {
      formatters_by_ft = {
        json = { "prettier" },
        jsonc = { "prettier" },
      },
      formatters = {
        prettier = {
          command = vim.fn.stdpath("data") .. "/mason/bin/prettier",
        },
      },
    },
  },
}
