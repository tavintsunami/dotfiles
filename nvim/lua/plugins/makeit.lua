return {
  {
    "stevearc/overseer.nvim",
    opts = {
      task_list = {
        direction = "bottom",
        min_height = 25,
        max_height = 25,
        default_detail = 1,
      },
      strategy = {
        "terminal",
        use_shell = true,
        shell = vim.o.shell,
      },
    },
  },
}
