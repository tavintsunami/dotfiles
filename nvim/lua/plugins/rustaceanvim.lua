return {
  -- Ensure mason installs codelldb for Rust debugging
  {
    "mason-org/mason.nvim",
    optional = true,
    opts = function(_, opts)
      opts.ensure_installed = opts.ensure_installed or {}
      vim.list_extend(opts.ensure_installed, { "codelldb" })
    end,
  },
  
  {
    "mrcjkb/rustaceanvim",
    version = "^6",
    ft = { "rust" }, -- Load only for Rust files
    dependencies = {
      "mason.nvim",
    },
    opts = {
      server = {
        default_settings = {
          ["rust-analyzer"] = {
            cargo = {
              allFeatures = true,
              loadOutDirsFromCheck = true,
              buildScripts = {
                enable = true,
              },
            },
            checkOnSave = true,
            procMacro = {
              enable = true,
            },
          },
        },
      },
    },
    config = function(_, opts)
      -- Setup codelldb adapter if mason has it installed
      local codelldb = vim.fn.exepath("codelldb")
      if codelldb and codelldb ~= "" then
        -- Get the library extension based on OS
        local uname = io.popen("uname"):read("*l")
        local liblldb_ext = uname == "Linux" and ".so" or ".dylib"
        
        -- Mason installs codelldb in a specific structure
        local mason_path = vim.fn.stdpath("data") .. "/mason/packages/codelldb"
        local liblldb_path = mason_path .. "/extension/lldb/lib/liblldb" .. liblldb_ext
        
        local cfg = require("rustaceanvim.config")
        opts.dap = {
          adapter = cfg.get_codelldb_adapter(codelldb, liblldb_path),
        }
      end
      
      vim.g.rustaceanvim = vim.tbl_deep_extend("force", vim.g.rustaceanvim or {}, opts or {})
    end,
  },
}
