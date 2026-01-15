return {
  {
    "marko-cerovac/material.nvim",
    priority = 1000,
    config = function()
      require("material").setup({
        contrast = {
          terminal = true, -- 启用终端对比度优化
          sidebars = true, -- 侧边栏对比度
          floating_windows = true, -- 浮动窗口对比度
          cursor_line = true, -- 光标行对比度
          non_current_windows = true, -- 非当前窗口对比度
        },
        styles = {
          comments = { italic = true },
          keywords = { italic = false },
          functions = { bold = true },
          strings = { bold = true },
          variables = { bold = true },
        },
        disable = {
          background = true, -- 启用透明背景
          term_colors = false, -- 保持终端颜色
          eob_lines = true, -- 启用文件末尾行
        },
        high_visibility = {
          lighter = false, -- 不使用更亮的颜色
          darker = true, -- 使用更暗的颜色
        },
        integrations = {
          mason = true,
          telescope = true,
          nvim_tree = true,
          indent_blankline = {
            enabled = true,
            colored_indent_levels = false,
          },
          bufferline = {
            underline_selected = false,
            underline_visible = false,
          },
        },
      })

      -- 设置终端友好的颜色方案
      vim.g.material_theme_style = "darker" -- 更暗的版本
      vim.cmd.colorscheme("material")
    end,
  },
}