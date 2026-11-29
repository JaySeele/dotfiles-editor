-- Lazy.nvim 自身的管理入口，归入 UI/插件管理领域。
-- ⚠️ 不能用上面的 keys spec 写法：LazyVim 自己的 <leader>L（LazyVim Changelog）是在
--    VeryLazy 阶段直接 vim.keymap.set 的全局键，keys 占位符会先被它覆盖，
--    改回 keys 会导致 <leader>L 变成 Changelog。现在用 VeryLazy + vim.schedule
--    保证在 LazyVim 之后执行，最终 <leader>L = 插件管理（引擎初始化阶段）。
return {
  {
    "folke/lazy.nvim",
    -- keys = { { "<leader>L", "<cmd>Lazy<cr>", desc = "插件管理（Lazy）" } },
    init = function()
      vim.api.nvim_create_autocmd("User", {
        pattern = "VeryLazy",
        once = true,
        callback = function()
          vim.schedule(function()
            vim.keymap.set("n", "<leader>L", "<cmd>Lazy<cr>", { desc = "插件管理（Lazy）" })
          end)
        end,
      })
    end,
  },
}
