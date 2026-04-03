return {
  -- ============================================================================
  -- diffview.nvim - Interface visual para diffs e histórico de git
  -- ============================================================================
  {
    "sindrets/diffview.nvim",
    dependencies = { "nvim-lua/plenary.nvim" },
    cmd = { "DiffviewOpen", "DiffviewClose", "DiffviewToggleFiles", "DiffviewFocusFiles", "DiffviewFileHistory" },
    keys = {
      { "<leader>gd", "<cmd>DiffviewOpen<cr>", desc = "Diff View Open" },
      { "<leader>gD", "<cmd>DiffviewClose<cr>", desc = "Diff View Close" },
      { "<leader>gh", "<cmd>DiffviewFileHistory %<cr>", desc = "File History (current)" },
      { "<leader>gH", "<cmd>DiffviewFileHistory<cr>", desc = "File History (repo)" },
    },
    opts = {},
  },

  -- ============================================================================
  -- gitlab.nvim - Integração com GitLab (MRs, reviews, pipelines)
  -- ============================================================================
  {
    "harrisoncramer/gitlab.nvim",
    dependencies = {
      "MunifTanjim/nui.nvim",
      "nvim-lua/plenary.nvim",
      "sindrets/diffview.nvim",
      "stevearc/dressing.nvim",
      "nvim-tree/nvim-web-devicons",
    },
    build = function()
      require("gitlab.server").build(true)
    end,
    keys = {
      { "<leader>gmr", function() require("gitlab").review() end, desc = "GitLab start review" },
      { "<leader>gmm", function() require("gitlab").merge() end, desc = "GitLab merge MR" },
      { "<leader>gmt", function() require("gitlab").toggle_discussions() end, desc = "GitLab toggle discussions" },
      { "<leader>gms", function() require("gitlab").summary() end, desc = "GitLab summary" },
      { "<leader>gma", function() require("gitlab").approve() end, desc = "GitLab approve MR" },
      { "<leader>gmR", function() require("gitlab").revoke() end, desc = "GitLab revoke approval" },
      { "<leader>gmn", function() require("gitlab").create_note() end, desc = "GitLab create note" },
      { "<leader>gmP", function() require("gitlab").pipeline() end, desc = "GitLab pipelines" },
      { "<leader>gmc", function() require("gitlab").choose_merge_request() end, desc = "GitLab choose MR" },
      { "<leader>gmC", function() require("gitlab").create_mr() end, desc = "GitLab create MR" },
      { "<leader>gmo", function() require("gitlab").open_in_browser() end, desc = "GitLab open in browser" },
      { "<leader>gmu", function() require("gitlab").copy_mr_url() end, desc = "GitLab copy MR URL" },
    },
    config = function()
      require("gitlab").setup({
        auth_provider = function()
          local token = os.getenv("GITLAB_TOKEN")
          return token, "https://code.ifoodcorp.com.br", nil
        end,
      })
    end,
  },
}
