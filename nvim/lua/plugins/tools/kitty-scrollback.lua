-- kitty-scrollback.nvim：在 kitty 里按 Cmd+Shift+N 把当前窗口的 scrollback 读进 nvim overlay，
-- 同一个键退出（退出靠 kitty 侧把 <C-c> 转给 nvim，见 MacConfig/kitty/kitty-macos.conf）。
-- 只有 overlay 的 nvim（KITTY_SCROLLBACK_NVIM=true）才会加载本插件，普通 nvim 不受影响。
return {
  {
    "mikesmithgh/kitty-scrollback.nvim",
    lazy = true,
    event = { "User KittyScrollbackLaunch" },
    cmd = {
      "KittyScrollbackGenerateKittens",
      "KittyScrollbackCheckHealth",
      "KittyScrollbackGenerateCommandLineEditing",
    },
    config = function()
      -- setup() 的“第一个无键元素”才是全局配置，所以必须再包一层数组
      local global = {
        -- 复制到系统剪贴板后不自动退出：留在 nvim 继续编辑 / 多次复制
        close_after_yank = false,
        -- 加载完成就收起状态小窗，不挡 scrollback 第一行
        status_window = { autoclose = true },
      }
      require("kitty-scrollback").setup({ global })

      -- 插件默认只给 <C-c> 映射了 n/i/t；visual 里按同一个键（kitty 转发 <C-c>）
      -- 只会退出 visual，退不掉 overlay，这里补上。
      vim.keymap.set("v", "<C-c>", function()
        require("kitty-scrollback.api").quit_all()
      end, { desc = "退出 scrollback（回 kitty）" })
    end,
  },
}
