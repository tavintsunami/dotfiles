-- Plugins extras para desenvolvimento em Go
return {

  -- ============================================================================
  -- go.nvim — comandos Go avançados: fill struct, add tags, if err, codelens, etc
  -- ============================================================================
  {
    "ray-x/go.nvim",
    dependencies = { "ray-x/guihua.lua", "neovim/nvim-lspconfig", "nvim-treesitter/nvim-treesitter" },
    ft = { "go", "gomod" },
    build = ':lua require("go.install").update_all_sync()',
    opts = {
      lsp_cfg = false,       -- usa o gopls já configurado no lspconfig
      lsp_gofumpt = true,
      lsp_on_attach = false, -- não sobrescreve on_attach do LazyVim
      dap_debug = true,
      dap_debug_gui = true,
      run_in_floaterm = false,
      floaterm = "auto",
      test_runner = "go",
      verbose_tests = true,
    },
    keys = {
      { "<leader>gsj", "<cmd>GoAddTag json<cr>",   ft = "go", desc = "Add json tags" },
      { "<leader>gsy", "<cmd>GoAddTag yaml<cr>",   ft = "go", desc = "Add yaml tags" },
      { "<leader>gsr", "<cmd>GoRmTag<cr>",          ft = "go", desc = "Remove tags" },
      { "<leader>gfs", "<cmd>GoFillStruct<cr>",     ft = "go", desc = "Fill struct" },
      { "<leader>gie", "<cmd>GoIfErr<cr>",          ft = "go", desc = "Add if err" },
      { "<leader>gim", "<cmd>GoImpl<cr>",           ft = "go", desc = "Implement interface" },
      { "<leader>gcv", "<cmd>GoCoverage<cr>",       ft = "go", desc = "Coverage toggle" },
      { "<leader>gcl", "<cmd>GoCodeLenAct<cr>",     ft = "go", desc = "Code lens action" },
    },
  },

  -- ============================================================================
  -- Neotest + adaptador Go para rodar testes de dentro do nvim
  -- ============================================================================
  {
    "nvim-neotest/neotest",
    optional = true,
    dependencies = {
      "fredrikaverpil/neotest-golang",
    },
    opts = {
      adapters = {
        ["neotest-golang"] = {
          go_test_args = { "-v", "-race", "-count=1" },
          dap_go_enabled = true, -- integra com nvim-dap-go para debug de testes
        },
      },
    },
  },

  -- ============================================================================
  -- nvim-dap-go — debug Go com Delve via DAP
  -- ============================================================================
  {
    "leoluz/nvim-dap-go",
    ft = "go",
    dependencies = { "mfussenegger/nvim-dap" },
    opts = {
      dap_configurations = {
        {
          type = "go",
          name = "Debug (Arguments)",
          request = "launch",
          program = "${file}",
          args = function()
            local args = vim.fn.input("Arguments: ")
            return vim.split(args, " ")
          end,
        },
      },
      delve = {
        path = "dlv",
        initialize_timeout_sec = 20,
        port = "${port}",
        args = {},
        build_flags = "",
      },
    },
  },

  -- ============================================================================
  -- Glow — lê e renderiza arquivos .md direto no nvim (sem sair do editor)
  -- Uso: :Glow  ou  :Glow <arquivo.md>
  -- ============================================================================
  {
    "ellisonleao/glow.nvim",
    cmd = "Glow",
    keys = {
      { "<leader>mg", "<cmd>Glow<cr>", desc = "Glow (preview markdown)" },
    },
    opts = {
      border = "rounded",
      style = "dark",
      pager = false,
      width = 120,
      height = 0,          -- 0 = auto
      width_ratio = 0.85,
      height_ratio = 0.85,
    },
  },

  -- ============================================================================
  -- Mason — garante que as ferramentas Go estão instaladas
  -- ============================================================================
  {
    "mason-org/mason.nvim",
    opts = function(_, opts)
      opts.ensure_installed = opts.ensure_installed or {}
      vim.list_extend(opts.ensure_installed, {
        "gopls",
        "golangci-lint",
        "goimports",
        "gofumpt",
        "delve",
      })
    end,
  },

  -- ============================================================================
  -- gopls — configuração detalhada (sobrescreve o default do LazyVim extras/lang/go)
  -- ============================================================================
  {
    "neovim/nvim-lspconfig",
    opts = {
      servers = {
        gopls = {
          settings = {
            gopls = {
              analyses = {
                shadow = true,        -- detecta variáveis sombreadas
                unusedparams = true,
                unusedresult = true,
                unusedwrite = true,
                useany = true,
              },
              staticcheck = true,
              gofumpt = true,         -- usa gofumpt como formatter
              usePlaceholders = true, -- placeholder nos snippets de completion
              completeUnimported = true,
              semanticTokens = true,
              codelenses = {
                gc_details = false,
                generate = true,
                regenerate_cgo = true,
                run_govulncheck = true,
                test = true,
                tidy = true,
                upgrade_dependency = true,
                vendor = true,
              },
              hints = {
                assignVariableTypes = true,
                compositeLiteralFields = true,
                compositeLiteralTypes = true,
                constantValues = true,
                functionTypeParameters = true,
                parameterNames = true,
                rangeVariableTypes = true,
              },
            },
          },
        },
      },
    },
  },

  -- ============================================================================
  -- conform.nvim — formata com goimports + gofumpt ao salvar
  -- ============================================================================
  {
    "stevearc/conform.nvim",
    optional = true,
    opts = {
      formatters_by_ft = {
        go = { "goimports", "gofumpt" },
        json = { "prettier" },
      },
    },
  },

  -- ============================================================================
  -- nvim-lint — lint com golangci-lint
  -- ============================================================================
  {
    "mfussenegger/nvim-lint",
    optional = true,
    opts = {
      linters_by_ft = {
        go = { "golangcilint" },
      },
    },
  },

  -- ============================================================================
  -- Which-key — grupo de atalhos Go
  -- ============================================================================
  {
    "folke/which-key.nvim",
    optional = true,
    opts = {
      spec = {
        { "<leader>mg", group = "markdown/glow" },
      },
    },
  },
}
