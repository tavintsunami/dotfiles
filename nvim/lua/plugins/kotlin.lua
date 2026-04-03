-- JetBrains official Kotlin LSP: https://github.com/Kotlin/kotlin-lsp
-- Install via: brew install JetBrains/utils/kotlin-lsp
return {
  -- Syntax highlighting
  {
    "nvim-treesitter/nvim-treesitter",
    opts = { ensure_installed = { "kotlin" } },
  },
  -- Linting and formatting tools (via Mason)
  {
    "mason-org/mason.nvim",
    opts = { ensure_installed = { "ktlint" } },
  },
  {
    "mfussenegger/nvim-lint",
    optional = true,
    opts = {
      linters_by_ft = { kotlin = { "ktlint" } },
    },
  },
  {
    "stevearc/conform.nvim",
    optional = true,
    opts = {
      formatters_by_ft = { kotlin = { "ktlint" } },
    },
  },
  -- JetBrains official Kotlin LSP (replaces kotlin_language_server)
  -- nvim-lspconfig has built-in support for kotlin_lsp, no manual registration needed
  {
    "neovim/nvim-lspconfig",
    opts = {
      servers = {
        kotlin_lsp = {},
        kotlin_language_server = { enabled = false },
      },
    },
  },
}
