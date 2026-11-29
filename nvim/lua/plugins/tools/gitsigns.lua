-- gitsigns 的 <leader>gh*（stage / reset / preview hunk 等 10 个键）由 LazyVim 在
-- on_attach 回调里 buffer-local 创建，snacks.lua 里 keys 的 false 关不掉（实测 gh* 全部存活）。
-- 这里包一层 on_attach：先执行 LazyVim 原逻辑（保留 ]h / [h / ]H / [H / ih 等），
-- 再把 <leader>gh* 从当前 buffer 删掉，实现真正禁用。
return {
  {
    "lewis6991/gitsigns.nvim",
    optional = true,
    opts = function(_, opts)
      local orig = opts.on_attach
      opts.on_attach = function(bufnr)
        if orig then
          orig(bufnr)
        end
        -- <leader> 在真实键位里已展开成 leader 字符（本配置是空格），所以按展开后的前缀匹配
        local prefix = (vim.g.mapleader or "\\") .. "gh"
        for _, mode in ipairs({ "n", "x" }) do
          for _, m in ipairs(vim.api.nvim_buf_get_keymap(bufnr, mode)) do
            if m.lhs:sub(1, #prefix) == prefix then
              pcall(vim.keymap.del, mode, m.lhs, { buffer = bufnr })
            end
          end
        end
      end
    end,
  },
}
