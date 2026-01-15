return {
  -- 状态栏：lualine
  {
    "nvim-lualine/lualine.nvim",
    dependencies = { "nvim-tree/nvim-web-devicons" },
    event = "VeryLazy",
    config = function()
      require("lualine").setup({
        options = {
          theme = "auto",
          section_separators = "",
          component_separators = "",
          globalstatus = true,
        },
      })
    end,
  },

  -- 缩进引导线：indent-blankline（新版名）
  {
    "lukas-reineke/indent-blankline.nvim",
    main = "ibl",
    event = "VeryLazy",
    config = function()
      require("ibl").setup({
        indent = { char = "│" },
        scope = { enabled = false }, -- 关闭 scope，科研写代码更清爽
      })
    end,
  },
}
