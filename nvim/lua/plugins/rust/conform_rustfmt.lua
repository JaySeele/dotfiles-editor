-- Rust 保存格式化：LazyVim Conform 统一管理保存 hook。
return {
  {
    "stevearc/conform.nvim",
    optional = true,
    opts = {
      formatters_by_ft = { rust = { "rustfmt" } },
      formatters = {
        -- rustfmt 按整条方法链宽度换行，不能按 `.` 的个数判断。
        -- 超过 45 字符就在每个 `.` 前换行（默认 60）。
        rustfmt = { append_args = { "--config", "chain_width=45" } },
      },
    },
  },
}
