-- ~/.config/nvim/init.lua
-- 最小、正确、lazy.nvim 官方推荐结构

--------------------------------------------------
-- 1. Leader key（必须在最前面）
--------------------------------------------------
vim.g.mapleader = " "
vim.g.maplocalleader = " "

--------------------------------------------------
-- 2. 基础选项
--------------------------------------------------
vim.opt.number = true
vim.opt.relativenumber = true
vim.opt.mouse = "a"
vim.opt.clipboard = "unnamedplus"
vim.opt.termguicolors = true

--------------------------------------------------
-- 3. lazy.nvim bootstrap
--------------------------------------------------
local lazypath = vim.fn.stdpath("data") .. "/lazy/lazy.nvim"
if not vim.loop.fs_stat(lazypath) then
  vim.fn.system({
    "git",
    "clone",
    "--filter=blob:none",
    "https://github.com/folke/lazy.nvim.git",
    "--branch=stable",
    lazypath,
  })
end
vim.opt.rtp:prepend(lazypath)

--------------------------------------------------
-- 4. load plugins
--------------------------------------------------
require("lazy").setup("plugins")


-- =========================
-- ⭐ nvim-tree 快捷键（就在这里加）
-- =========================
vim.keymap.set("n", "<leader>e", "<cmd>NvimTreeToggle<CR>", {
  desc = "Toggle NvimTree"
})

vim.keymap.set("n", "<leader>f", "<cmd>NvimTreeFindFile<CR>", {
  desc = "Find file in NvimTree"
})
