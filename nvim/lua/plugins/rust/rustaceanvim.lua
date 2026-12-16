-- Rust LSP 配置。
-- 键位（<leader>rc / rd / re / rm / ro）统一在 lua/plugins/ui/snacks.lua 的 -- rust 段声明
-- （keys + ft = "rust"，仍是 Rust buffer 专用），这里只留 LSP 行为与 rust-analyzer 设置。
return {
  {
    "neovim/nvim-lspconfig",
    opts = { servers = { rust_analyzer = { enabled = false } } },
  },
  {
    "mrcjkb/rustaceanvim",
    version = "^9",
    ft = { "rust" },
    init = function()
      vim.g.rustaceanvim = {
        server = {
          on_attach = function(_, bufnr)
            -- 内联提示（参数名 / 类型等灰色提示）默认关闭，用 <leader>rh 按 buffer 切换。
            vim.lsp.inlay_hint.enable(false, { bufnr = bufnr })
          end,
          default_settings = {
            ["rust-analyzer"] = {
              cargo = { allFeatures = true, buildScripts = { enable = true } },
              check = { command = "clippy", extraArgs = { "--no-deps" } },
              procMacro = { enable = true },
              files = {
                exclude = { ".direnv", ".git", ".github", "bin", "node_modules", "target", "venv", ".venv" },
                watcher = "client",
              },
            },
          },
        },
      }
    end,
  },
}
