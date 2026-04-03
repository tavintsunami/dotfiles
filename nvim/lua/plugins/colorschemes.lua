return {
  {
    "ellisonleao/gruvbox.nvim",
    priority = 1000,
    config = function(_, opts)
      require("gruvbox").setup(opts)
    end,
    opts = {
      terminal_colors = true,
      undercurl = true,
      underline = true,
      bold = true,
      italic = {
        strings = true,
        emphasis = true,
        comments = true,
        operators = false,
        folds = true,
      },
      strikethrough = true,
      invert_selection = false,
      invert_signs = false,
      invert_tabline = false,
      invert_intend_guides = false,
      inverse = true,
      contrast = "", -- "hard", "soft" ou ""
      palette_overrides = {},
      overrides = {},
      dim_inactive = false,
      transparent_mode = false,
    },
  },
  {
    "catppuccin/nvim",
    name = "catppuccin",
    priority = 1000,
    config = function(_, opts)
      require("catppuccin").setup(opts)
    end,
    opts = {
      transparent_background = false,
      flavour = "mocha",
    },
  },
  {
    "rose-pine/neovim",
    name = "rose-pine",
    priority = 1000,
    config = function(_, opts)
      require("rose-pine").setup(opts)
    end,
    opts = {
      styles = {
        transparency = false,
      },
    },
  },
}
