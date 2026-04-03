return {

  -- ============================================================================
  -- aerial.nvim - Outline de símbolos com navegação rápida (integra treesitter+lsp)
  -- ============================================================================
  {
    "stevearc/aerial.nvim",
    dependencies = { "nvim-treesitter/nvim-treesitter", "nvim-tree/nvim-web-devicons" },
    cmd = { "AerialToggle", "AerialOpen", "AerialNavToggle" },
    keys = {
      { "<leader>co", "<cmd>AerialToggle<cr>",    desc = "Aerial Outline Toggle" },
      { "<leader>cn", "<cmd>AerialNavToggle<cr>", desc = "Aerial Nav Toggle" },
      { "{",          "<cmd>AerialPrev<cr>",       desc = "Aerial prev symbol" },
      { "}",          "<cmd>AerialNext<cr>",       desc = "Aerial next symbol" },
    },
    opts = {
      backends = { "lsp", "treesitter", "markdown", "asciidoc", "man" },
      layout = {
        width = 35,
        default_direction = "right",
        placement = "window",
      },
      attach_mode = "window",
      show_guides = true,
      filter_kind = {
        "Class", "Constructor", "Enum", "Function",
        "Interface", "Module", "Method", "Struct",
      },
    },
  },

  -- ============================================================================
  -- harpoon2 - Marca arquivos frequentes por projeto e alterna entre eles
  -- ============================================================================
  {
    "ThePrimeagen/harpoon",
    branch = "harpoon2",
    dependencies = { "nvim-lua/plenary.nvim" },
    keys = function()
      local harpoon = require("harpoon")
      return {
        { "<leader>ha", function() harpoon:list():add() end,                               desc = "Harpoon add file" },
        { "<leader>hh", function() harpoon.ui:toggle_quick_menu(harpoon:list()) end,       desc = "Harpoon menu" },
        { "<C-1>",      function() harpoon:list():select(1) end,                           desc = "Harpoon file 1" },
        { "<C-2>",      function() harpoon:list():select(2) end,                           desc = "Harpoon file 2" },
        { "<C-3>",      function() harpoon:list():select(3) end,                           desc = "Harpoon file 3" },
        { "<C-4>",      function() harpoon:list():select(4) end,                           desc = "Harpoon file 4" },
        { "<leader>hp", function() harpoon:list():prev() end,                              desc = "Harpoon prev" },
        { "<leader>hn", function() harpoon:list():next() end,                              desc = "Harpoon next" },
      }
    end,
    opts = {
      settings = {
        save_on_toggle = true,
        sync_on_ui_close = true,
      },
    },
  },

}
