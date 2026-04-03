-- Plugins extras para ajudar no aprendizado e desenvolvimento em Rust
return {
  -- ============================================================================
  -- Crates.nvim - Gerenciamento de dependências do Cargo.toml
  -- ============================================================================
  {
    "saecki/crates.nvim",
    event = { "BufRead Cargo.toml" },
    opts = {
      completion = {
        crates = {
          enabled = true, -- Autocomplete de crates
        },
      },
      lsp = {
        enabled = true,
        actions = true, -- Code actions para atualizar versões
        completion = true,
        hover = true, -- Hover para ver informações de crates
      },
    },
  },

  -- ============================================================================
  -- Rustaceanvim Test Explorer
  -- ============================================================================
  {
    "nvim-neotest/neotest",
    optional = true,
    dependencies = {
      "rouge8/neotest-rust",
    },
    opts = {
      adapters = {
        ["neotest-rust"] = {},
      },
    },
  },

  -- ============================================================================
  -- Outline.nvim - Navegação visual da estrutura do código (substitui symbols-outline)
  -- ============================================================================
  {
    "hedyhli/outline.nvim",
    cmd = { "Outline", "OutlineOpen" },
    keys = {
      { "<leader>cs", "<cmd>Outline<cr>", desc = "Toggle Outline" },
    },
    opts = {
      outline_window = {
        width = 30,
        auto_close = false,
      },
      keymaps = {
        close = { "<Esc>", "q" },
        goto_location = "<Cr>",
        peek_location = "o",
        hover_symbol = "K",
        rename_symbol = "r",
        code_actions = "a",
        fold = "h",
        unfold = "l",
        fold_all = "zm",
        unfold_all = "zr",
      },
    },
  },

  -- ============================================================================
  -- Trouble - Lista de diagnósticos, referências, etc
  -- ============================================================================
  {
    "folke/trouble.nvim",
    cmd = { "TroubleToggle", "Trouble" },
    opts = {
      use_diagnostic_signs = true,
      action_keys = {
        close = "q",
        cancel = "<esc>",
        refresh = "r",
        jump = { "<cr>", "<tab>" },
        open_split = { "<c-x>" },
        open_vsplit = { "<c-v>" },
        open_tab = { "<c-t>" },
        jump_close = { "o" },
        toggle_mode = "m",
        toggle_preview = "P",
        hover = "K",
        preview = "p",
        close_folds = { "zM", "zm" },
        open_folds = { "zR", "zr" },
        toggle_fold = { "zA", "za" },
        previous = "k",
        next = "j",
      },
    },
  },

  -- ============================================================================
  -- Todo Comments - Destaca TODOs, FIXMEs, etc
  -- ============================================================================
  {
    "folke/todo-comments.nvim",
    cmd = { "TodoTrouble", "TodoTelescope" },
    event = { "BufReadPost", "BufNewFile" },
    opts = {
      signs = true,
      keywords = {
        FIX = { icon = " ", color = "error", alt = { "FIXME", "BUG", "FIXIT", "ISSUE" } },
        TODO = { icon = " ", color = "info" },
        HACK = { icon = " ", color = "warning" },
        WARN = { icon = " ", color = "warning", alt = { "WARNING", "XXX" } },
        PERF = { icon = " ", alt = { "OPTIM", "PERFORMANCE", "OPTIMIZE" } },
        NOTE = { icon = " ", color = "hint", alt = { "INFO" } },
        TEST = { icon = "⏲ ", color = "test", alt = { "TESTING", "PASSED", "FAILED" } },
      },
    },
  },

  -- ============================================================================
  -- nvim-autopairs - Auto-fecha parênteses, colchetes, etc
  -- ============================================================================
  {
    "windwp/nvim-autopairs",
    event = "InsertEnter",
    opts = {
      check_ts = true, -- Usa treesitter
      ts_config = {
        rust = { "string" }, -- Não fecha em strings
      },
      fast_wrap = {
        map = "<M-e>",
        chars = { "{", "[", "(", '"', "'" },
        pattern = [=[[%'%"%>%]%)%}%,]]=],
        end_key = "$",
        keys = "qwertyuiopzxcvbnmasdfghjkl",
        check_comma = true,
        highlight = "Search",
        highlight_grey = "Comment",
      },
    },
  },

  -- ============================================================================
  -- Comment.nvim - Comentários inteligentes
  -- ============================================================================
  {
    "numToStr/Comment.nvim",
    event = { "BufReadPost", "BufNewFile" },
    opts = {
      padding = true,
      sticky = true,
      ignore = "^$",
      toggler = {
        line = "gcc",
        block = "gbc",
      },
      opleader = {
        line = "gc",
        block = "gb",
      },
      mappings = {
        basic = true,
        extra = true,
      },
    },
  },

  -- ============================================================================
  -- nvim-surround - Manipular delimitadores (parênteses, aspas, etc)
  -- ============================================================================
  {
    "kylechui/nvim-surround",
    version = "*",
    event = "VeryLazy",
    keys = {
      { "<C-g>s", mode = "i", desc = "Surround insert" },
      { "<C-g>S", mode = "i", desc = "Surround insert line" },
      { "ys", mode = "n", desc = "Surround add" },
      { "yss", mode = "n", desc = "Surround add line" },
      { "yS", mode = "n", desc = "Surround add line (new line)" },
      { "ySS", mode = "n", desc = "Surround add cur line" },
      { "S", mode = "v", desc = "Surround visual" },
      { "gS", mode = "v", desc = "Surround visual line" },
      { "ds", mode = "n", desc = "Surround delete" },
      { "cs", mode = "n", desc = "Surround change" },
      { "cS", mode = "n", desc = "Surround change line" },
    },
  },

  -- ============================================================================
  -- Telescope extensions úteis
  -- ============================================================================
  {
    "nvim-telescope/telescope.nvim",
    optional = true,
    keys = {
      { "<leader>ft", "<cmd>TodoTelescope<cr>", desc = "Find TODOs" },
      { "<leader>fT", "<cmd>TodoTelescope keywords=TODO,FIX,FIXME<cr>", desc = "Find TODO/FIX/FIXME" },
    },
  },

  -- ============================================================================
  -- Which-key - Já vem no LazyVim, mas vamos adicionar grupos personalizados
  -- ============================================================================
  {
    "folke/which-key.nvim",
    optional = true,
    opts = {
      spec = {
        { "<leader>r", group = "rust", icon = "🦀" },
        { "<leader>t", group = "test" },
      },
    },
  },

  -- ============================================================================
  -- Noice.nvim - Melhor visualização de doc comments e mensagens LSP
  -- ============================================================================
  {
    "folke/noice.nvim",
    optional = true,
    opts = {
      presets = {
        lsp_doc_border = true, -- Adiciona borda aos doc comments
      },
      lsp = {
        hover = {
          enabled = true,
          silent = false, -- Mostra notificações
        },
        signature = {
          enabled = true,
        },
        override = {
          -- Melhor renderização de markdown nos doc comments
          ["vim.lsp.util.convert_input_to_markdown_lines"] = true,
          ["vim.lsp.util.stylize_markdown"] = true,
          ["cmp.entry.get_documentation"] = true,
        },
      },
    },
  },
}

