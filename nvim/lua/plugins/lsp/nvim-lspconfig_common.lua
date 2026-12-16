-- 通用 LSP 能力、诊断显示和默认 LSP 键位覆盖。
local capabilities
local ok, caps = pcall(function()
  return require("blink.cmp").get_lsp_capabilities()
end)
if ok then
  capabilities = caps
end

return {
  {
    "neovim/nvim-lspconfig",
    init = function()
      vim.lsp.handlers["$/progress"] = function() end
      vim.api.nvim_create_autocmd("LspAttach", {
        group = vim.api.nvim_create_augroup("UserLspBaseKeymaps", { clear = true }),
        callback = function(args)
          vim.keymap.set("n", "K", "10k", { buffer = args.buf, desc = "向上移动10行" })
        end,
      })
    end,
    opts = {
      -- LazyVim 默认会给所有 LSP 自动打开 inlay hints；排除 rust，
      -- 避免把 rustaceanvim.lua 里默认关闭的 Rust 内联提示重新打开（<leader>rh 切换）。
      inlay_hints = { exclude = { "vue", "rust" } },
      diagnostics = {
        virtual_text = {
          spacing = 4,
          source = "if_many",
          prefix = "●",
          severity = { min = vim.diagnostic.severity.WARN },
        },
      },
      servers = {
        ["*"] = {
          capabilities = capabilities,
          -- 关掉不想要的 LazyVim LSP 键（官方 off 开关：false 条目在源头移除，
          -- LspAttach 时根本不会创建，没有 drop_keymaps 那种「晚开 buffer 删不掉」的竞态）。
          -- 来源：LazyVim lsp/init.lua 与 extras/editor/snacks_picker.lua 的 servers["*"].keys。
          -- 注意：mode 必须和原定义一致（ca/cc 是 { "n", "x" }），否则匹配不上关不掉。
          -- <leader>cr（重命名字符）和 gK（签名帮助）保留，不在列表里。
          keys = {
            { "K", false },
            { "gd", false },
            { "gD", false },
            { "gI", false },
            { "gr", false },
            { "gy", false },
            { "gai", false },
            { "gao", false },
            { "<leader>ca", false, mode = { "n", "x" } },
            { "<leader>cA", false },
            { "<leader>cc", false, mode = { "n", "x" } }, -- 让位给 snacks.lua 的全局「拷贝文件绝对路径」
            { "<leader>cC", false },
            { "<leader>cl", false },
            { "<leader>cR", false },
            { "<leader>ss", false },
            { "<leader>sS", false },
          },
        },
      },
      setup = {},
    },
  },
  -- LazyVim 默认的 lint 入口目前不使用，保留禁用覆盖但不再安装/锁定它。
  { "mfussenegger/nvim-lint", enabled = false },
}
