return {
  {
    "loctvl842/monokai-pro.nvim",
    priority = 1000,
    lazy = false,
    config = function()
      require("monokai-pro").setup({
        filter = "machine", -- 更暗的机器风格，比ristretto更深
        background_clear = { "float_win", "telescope", "nvim-tree" }, -- ✅ 修正：必须是 table
        transparent_background = true, -- 启用透明背景以获得更深的暗色效果
        devicons = true,
        styles = {
          comment = { italic = true },
          keyword = { italic = false },
        },
        plugins = {
          bufferline = { underline_selected = false, underline_visible = false },
          indent_blankline = { context_highlight = "pro" },
          telescope = { style = "pro" },
          nvim_tree = { contrast = true }, -- 注意：是 nvim_tree 不是 nvimtree
        },
      })

      vim.cmd.colorscheme("monokai-pro")
    end,
  },
}
