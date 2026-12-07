-- 状态栏父文件夹名：同名文件（main.rs、README.md 等）靠父目录区分。
-- 嵌套文件的状态栏路径本身已含父目录（src/main.rs），此时不再重复显示；
-- 只有文件直接位于当前目录（路径只有文件名）时才补上父文件夹名。
local function parent_dir()
  if vim.bo.buftype ~= "" then
    return ""
  end
  local name = vim.api.nvim_buf_get_name(0)
  if name == "" then
    return ""
  end
  if vim.fn.fnamemodify(name, ":."):find("/", 1, true) then
    return ""
  end
  return vim.fn.fnamemodify(name, ":p:h:t")
end

return {
  {
    "nvim-lualine/lualine.nvim",
    dependencies = { "nvim-tree/nvim-web-devicons" },
    -- 用函数形式的 opts：lazy 会把 LazyVim 已算好的 sections 传进来，直接追加组件，
    -- 不会覆盖 LazyVim 默认的 root_dir / diagnostics / pretty_path。
    opts = function(_, opts)
      opts.options = opts.options or {}

      -- 取 lualine 的 auto 主题并清除分段底色，适配透明背景。
      opts.options.theme = function()
        local theme = require("lualine.utils.loader").load_theme("auto")
        local function bright(color)
          if type(color) ~= "string" or not color:match("^#%x%x%x%x%x%x$") then
            return nil
          end
          local r = tonumber(color:sub(2, 3), 16)
          local g = tonumber(color:sub(4, 5), 16)
          local b = tonumber(color:sub(6, 7), 16)
          return (r * 2 + g * 3 + b) / 6 / 256
        end
        for _, sections in pairs(theme) do
          for name, section in pairs(sections) do
            if type(section) == "table" then
              local fg, bg = bright(section.fg), bright(section.bg)
              if name == "a" and fg and bg and bg > fg then
                section.fg = section.bg
              end
              section.bg = nil
            end
          end
        end
        return theme
      end
      opts.options.section_separators = { left = "", right = "" }
      opts.options.component_separators = { left = "|", right = "|" }

      opts.sections = opts.sections or {}
      opts.sections.lualine_c = opts.sections.lualine_c or {}
      table.insert(opts.sections.lualine_c, {
        parent_dir,
        icon = " ",
        padding = { left = 1, right = 0 },
      })
    end,
  },
}
