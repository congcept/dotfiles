-- Options are automatically loaded before lazy.nvim startup
-- Default options that are always set: https://github.com/LazyVim/LazyVim/blob/main/lua/lazyvim/config/options.lua

-- Avoid Prettier conflicts with Biome when no Prettier config is present
vim.g.lazyvim_prettier_needs_config = true

local opt = vim.opt

opt.swapfile = false
opt.scrolloff = 8
opt.breakindent = true
opt.foldenable = false
opt.conceallevel = 0
