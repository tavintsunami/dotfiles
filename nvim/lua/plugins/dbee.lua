return {
  -- ============================================================================
  -- vim-dadbod - Core de execução de queries em bancos de dados
  -- ============================================================================
  {
    "tpope/vim-dadbod",
    lazy = true,
  },

  -- ============================================================================
  -- vim-dadbod-ui - Interface visual para explorar bancos e executar queries
  -- ============================================================================
  {
    "kristijanhusak/vim-dadbod-ui",
    dependencies = {
      "tpope/vim-dadbod",
      { "kristijanhusak/vim-dadbod-completion", ft = { "sql", "mysql", "plsql" }, lazy = true },
    },
    cmd = { "DBUI", "DBUIToggle", "DBUIAddConnection", "DBUIFindBuffer" },
    keys = {
      { "<leader>Db", "<cmd>DBUIToggle<cr>",        desc = "󰆼 Database Toggle" },
      { "<leader>Da", "<cmd>DBUIAddConnection<cr>", desc = "󰆼 Database Add Connection" },
      { "<leader>Df", "<cmd>DBUIFindBuffer<cr>",    desc = "󰆼 Database Find Buffer" },
    },
    init = function()
      vim.g.db_ui_use_nerd_fonts = 1
      vim.g.db_ui_save_location = vim.fn.stdpath("data") .. "/db_ui"
      vim.g.db_ui_auto_execute_table_helpers = 1
    end,
  },
}
