-- Keymaps are automatically loaded on the VeryLazy event
-- Default keymaps that are always set: https://github.com/LazyVim/LazyVim/blob/main/lua/lazyvim/config/keymaps.lua
-- Add any additional keymaps here

local function map(mode, lhs, rhs, opts)
  local keys = require("lazy.core.handler").handlers.keys
  ---@cast keys LazyKeysHandler
  if not keys.active[keys.parse({ lhs, mode = mode }).id] then
    opts = opts or {}
    opts.silent = opts.silent ~= false
    if opts.remap and not vim.g.vscode then
      opts.remap = nil
    end
    vim.keymap.set(mode, lhs, rhs, opts)
  end
end

-- ============================================================================
-- Oil.nvim
-- ============================================================================
map("n", "-", "<cmd>Oil<cr>", { desc = "Open oil.nvim" })
map("n", "<leader>-", function()
  require("oil").toggle_float()
end, { desc = "Open parent directory in floating window" })

-- ============================================================================
-- Neo-tree
-- ============================================================================
map("n", "<leader>E", "<cmd>Neotree toggle buffers<cr>", { desc = "Toggle Buffers Explorer" })

-- ============================================================================
-- Telescope
-- ============================================================================
map("n", "<leader><space>", "<cmd>Telescope find_files<cr>")
map("n", "<leader>fw", "<cmd>Telescope live_grep<cr>")
map("n", "<leader>fa", "<cmd>Telescope live_grep_args<cr>")
map("n", "<leader>fx", "<cmd>Telescope find_files find_command=rg,--ignore,--hidden,--files,--glob=.env<cr>")

-- ============================================================================
-- Transparent
-- ============================================================================
map("n", "<leader>uT", "<cmd>TransparentEnable<cr>", { desc = "Enable background transparency" })
map("n", "<leader>ut", "<cmd>TransparentToggle<cr>", { desc = "Toggle background transparency" })

-- ============================================================================
-- mini.nvim
-- ============================================================================
map("n", "<leader>C", function()
  require("mini.bufremove").delete(0, false)
end, { desc = "Delete Buffer" })

-- ============================================================================
-- Utilities
-- ============================================================================
map("n", "<leader>r", [[:%s/\<<C-r><C-w>\>/<C-r><C-w>/gI]], { desc = "Search and Replace RegExp" })
map("n", "tn", "<cmd>tabnew<cr>")
map("n", "<leader>n", "<cmd>noh<cr>", { desc = "Remove highlighting of search matches" })

-- center screen on navigation
map("n", "<C-d>", "<C-d>zz")
map("n", "<C-u>", "<C-u>zz")
map("n", "n", "nzzzv")
map("n", "N", "Nzzzv")

-- visual paste without overwriting register
map("v", "p", '"_dP')
map("v", "<", "<gv")
map("v", ">", ">gv")

-- moving lines in visual mode
map("x", "J", ":m '>+1<cr>gv=gv")
map("x", "K", ":m '<-2<cr>gv=gv")

-- ============================================================================
-- DAP (Debugging) Keymaps
-- ============================================================================

-- DAP Core keymaps
local dap_available, dap = pcall(require, "dap")
if dap_available then
  vim.keymap.set("n", "<leader>dB", function()
    dap.set_breakpoint(vim.fn.input("Breakpoint condition: "))
  end, { desc = "Breakpoint Condition" })
  
  vim.keymap.set("n", "<leader>db", function()
    dap.toggle_breakpoint()
  end, { desc = "Toggle Breakpoint" })
  
  vim.keymap.set("n", "<leader>dc", function()
    dap.continue()
  end, { desc = "Continue" })
  
  vim.keymap.set("n", "<leader>dC", function()
    dap.run_to_cursor()
  end, { desc = "Run to Cursor" })
  
  vim.keymap.set("n", "<leader>dg", function()
    dap.goto_()
  end, { desc = "Go to line (no execute)" })
  
  vim.keymap.set("n", "<leader>di", function()
    dap.step_into()
  end, { desc = "Step Into" })
  
  vim.keymap.set("n", "<leader>dj", function()
    dap.down()
  end, { desc = "Down" })
  
  vim.keymap.set("n", "<leader>dk", function()
    dap.up()
  end, { desc = "Up" })
  
  vim.keymap.set("n", "<leader>dl", function()
    dap.run_last()
  end, { desc = "Run Last" })
  
  vim.keymap.set("n", "<leader>do", function()
    dap.step_out()
  end, { desc = "Step Out" })
  
  vim.keymap.set("n", "<leader>dO", function()
    dap.step_over()
  end, { desc = "Step Over" })
  
  vim.keymap.set("n", "<leader>dp", function()
    dap.pause()
  end, { desc = "Pause" })
  
  vim.keymap.set("n", "<leader>dr", function()
    dap.repl.toggle()
  end, { desc = "Toggle REPL" })
  
  vim.keymap.set("n", "<leader>ds", function()
    dap.session()
  end, { desc = "Session" })
  
  vim.keymap.set("n", "<leader>dt", function()
    dap.terminate()
  end, { desc = "Terminate" })
  
  vim.keymap.set("n", "<leader>dw", function()
    require("dap.ui.widgets").hover()
  end, { desc = "Widgets" })
end

-- DAP UI keymaps
local dapui_available, dapui = pcall(require, "dapui")
if dapui_available then
  vim.keymap.set("n", "<leader>du", function()
    dapui.toggle()
  end, { desc = "Dap UI" })
  
  vim.keymap.set({ "n", "x" }, "<leader>de", function()
    dapui.eval()
  end, { desc = "Eval" })
end

-- ============================================================================
-- Rust Keymaps (rustaceanvim)
-- ============================================================================

-- These keymaps are only available in Rust buffers
vim.api.nvim_create_autocmd("FileType", {
  pattern = "rust",
  callback = function(event)
    local bufnr = event.buf
    
    -- Code Actions específicas do Rust
    vim.keymap.set("n", "<leader>cR", function()
      vim.cmd.RustLsp("codeAction")
    end, { desc = "Rust Code Action", buffer = bufnr })
    
    -- Hover actions (mostra opções como Run, Debug, etc)
    vim.keymap.set("n", "<leader>rh", function()
      vim.cmd.RustLsp({ "hover", "actions" })
    end, { desc = "Rust Hover Actions", buffer = bufnr })
    
    -- Debuggables do Rust
    vim.keymap.set("n", "<leader>dR", function()
      vim.cmd.RustLsp("debuggables")
    end, { desc = "Rust Debuggables", buffer = bufnr })
    
    -- Runnables (executar testes, binários, etc)
    vim.keymap.set("n", "<leader>rr", function()
      vim.cmd.RustLsp("runnables")
    end, { desc = "Rust Runnables", buffer = bufnr })
    
    -- Explain Error (explicação detalhada de erros do compilador)
    vim.keymap.set("n", "<leader>re", function()
      vim.cmd.RustLsp("explainError")
    end, { desc = "Rust Explain Error", buffer = bufnr })
    
    -- Open Cargo.toml
    vim.keymap.set("n", "<leader>rc", function()
      vim.cmd.RustLsp("openCargo")
    end, { desc = "Rust Open Cargo.toml", buffer = bufnr })
    
    -- Parent Module
    vim.keymap.set("n", "<leader>rp", function()
      vim.cmd.RustLsp("parentModule")
    end, { desc = "Rust Parent Module", buffer = bufnr })
    
    -- View Crate Graph
    vim.keymap.set("n", "<leader>rv", function()
      vim.cmd.RustLsp("crateGraph")
    end, { desc = "Rust View Crate Graph", buffer = bufnr })
    
    -- Expand Macro
    vim.keymap.set("n", "<leader>rm", function()
      vim.cmd.RustLsp("expandMacro")
    end, { desc = "Rust Expand Macro", buffer = bufnr })
    
    -- Move Item (up/down)
    vim.keymap.set("n", "<leader>rU", function()
      vim.cmd.RustLsp("moveItem", "up")
    end, { desc = "Rust Move Item Up", buffer = bufnr })
    
    vim.keymap.set("n", "<leader>rD", function()
      vim.cmd.RustLsp("moveItem", "down")
    end, { desc = "Rust Move Item Down", buffer = bufnr })
  end,
})

-- ============================================================================
-- Crates.nvim Keymaps (para Cargo.toml)
-- ============================================================================

vim.api.nvim_create_autocmd("BufRead", {
  pattern = "Cargo.toml",
  callback = function(event)
    local bufnr = event.buf
    local crates = require("crates")
    
    -- Update crate
    vim.keymap.set("n", "<leader>ru", function()
      crates.update_crate()
    end, { desc = "Update Crate", buffer = bufnr })
    
    -- Update all crates
    vim.keymap.set("n", "<leader>rU", function()
      crates.update_all_crates()
    end, { desc = "Update All Crates", buffer = bufnr })
    
    -- Upgrade crate
    vim.keymap.set("n", "<leader>rg", function()
      crates.upgrade_crate()
    end, { desc = "Upgrade Crate", buffer = bufnr })
    
    -- Upgrade all crates
    vim.keymap.set("n", "<leader>rG", function()
      crates.upgrade_all_crates()
    end, { desc = "Upgrade All Crates", buffer = bufnr })
    
    -- Open homepage
    vim.keymap.set("n", "<leader>rH", function()
      crates.open_homepage()
    end, { desc = "Open Crate Homepage", buffer = bufnr })
    
    -- Open documentation
    vim.keymap.set("n", "<leader>rd", function()
      crates.open_documentation()
    end, { desc = "Open Crate Documentation", buffer = bufnr })
    
    -- Open crates.io
    vim.keymap.set("n", "<leader>rC", function()
      crates.open_crates_io()
    end, { desc = "Open Crates.io", buffer = bufnr })
  end,
})

-- ============================================================================
-- Paste Inner (pi) — substitui conteúdo interno pelo último yank (registro 0)
-- Uso: yank algo, navegue, use pi" / pi( / pi{ / pi[ para substituir
-- ============================================================================

local function paste_inner(char)
  return '"_ci' .. char .. '<C-r>0<Esc>'
end

vim.keymap.set("n", 'pi"', paste_inner('"'), { noremap = true, desc = "Paste inner double quotes" })
vim.keymap.set("n", "pi'", paste_inner("'"), { noremap = true, desc = "Paste inner single quotes" })
vim.keymap.set("n", "pi(", paste_inner("("), { noremap = true, desc = "Paste inner parentheses" })
vim.keymap.set("n", "pi)", paste_inner(")"), { noremap = true, desc = "Paste inner parentheses" })
vim.keymap.set("n", "pi{", paste_inner("{"), { noremap = true, desc = "Paste inner curly braces" })
vim.keymap.set("n", "pi}", paste_inner("}"), { noremap = true, desc = "Paste inner curly braces" })
vim.keymap.set("n", "pi[", paste_inner("["), { noremap = true, desc = "Paste inner brackets" })
vim.keymap.set("n", "pi]", paste_inner("]"), { noremap = true, desc = "Paste inner brackets" })

-- ============================================================================
-- General Utility Keymaps
-- ============================================================================

-- Trouble (lista de diagnósticos)
vim.keymap.set("n", "<leader>xx", "<cmd>TroubleToggle<cr>", { desc = "Toggle Trouble" })
vim.keymap.set("n", "<leader>xw", "<cmd>TroubleToggle workspace_diagnostics<cr>", { desc = "Workspace Diagnostics" })
vim.keymap.set("n", "<leader>xd", "<cmd>TroubleToggle document_diagnostics<cr>", { desc = "Document Diagnostics" })
vim.keymap.set("n", "<leader>xl", "<cmd>TroubleToggle loclist<cr>", { desc = "Location List" })
vim.keymap.set("n", "<leader>xq", "<cmd>TroubleToggle quickfix<cr>", { desc = "Quickfix" })
vim.keymap.set("n", "<leader>xr", "<cmd>TroubleToggle lsp_references<cr>", { desc = "LSP References" })

-- Todo Comments
vim.keymap.set("n", "]t", function()
  require("todo-comments").jump_next()
end, { desc = "Next TODO" })

vim.keymap.set("n", "[t", function()
  require("todo-comments").jump_prev()
end, { desc = "Previous TODO" })

vim.keymap.set("n", "<leader>xt", "<cmd>TodoTrouble<cr>", { desc = "TODOs (Trouble)" })
vim.keymap.set("n", "<leader>xT", "<cmd>TodoTrouble keywords=TODO,FIX,FIXME<cr>", { desc = "TODO/FIX/FIXME (Trouble)" })
