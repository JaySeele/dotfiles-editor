return {
  {
    "mikavilpas/yazi.nvim",
    event = "VeryLazy",
    keys = {
      -- 原在 snacks.lua，yazi 属 tools 领域，移回这里
      { "<leader>a", "<cmd>Yazi cwd<cr>", desc = "yazi" },
      -- { "<leader>-", "<cmd>Yazi<cr>", mode = { "n", "v" }, desc = "在当前文件中打开yazi" },
      -- { "<c-up>", "<cmd>Yazi toggle<cr>", desc = "恢复上次yazi会话" },
    },
    opts = {
      open_for_directories = false,
      keymaps = { show_help = "<f1>" },
    },
    init = function()
      vim.g.loaded_netrwPlugin = 1
    end,
  },
}
