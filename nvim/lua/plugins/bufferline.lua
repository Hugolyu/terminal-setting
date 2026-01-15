return {
  "akinsho/bufferline.nvim",
  version = "*",
  dependencies = {
    "nvim-tree/nvim-web-devicons",
  },
  event = "VeryLazy",
  config = function()
    require("bufferline").setup({
      options = {
        mode = "buffers", -- buffers | tabs
        numbers = "ordinal", -- 1 2 3 4
        diagnostics = "nvim_lsp", -- 显示 LSP 错误提示
        separator_style = "slant", -- slant | padded_slant | thick | thin
        show_buffer_close_icons = true,
        show_close_icon = false,
        always_show_bufferline = true,

        -- 与 nvim-tree 共存（重要）
        offsets = {
          {
            filetype = "NvimTree",
            text = "File Explorer",
            highlight = "Directory",
            separator = true,
          },
        },
      },
    })
  end,
}
