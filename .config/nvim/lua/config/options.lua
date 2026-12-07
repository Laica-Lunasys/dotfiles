-- Options are automatically loaded before lazy.nvim startup
-- Default options that are always set: https://github.com/LazyVim/LazyVim/blob/main/lua/lazyvim/config/options.lua
-- Add any additional options here
vim.opt.conceallevel = 0
vim.opt.relativenumber = false

-- Editor options
vim.opt.tabstop = 4
vim.opt.shiftwidth = 4
vim.opt.autoindent = true
vim.opt.smartindent = true
vim.opt.expandtab = true

-- Expand status area
vim.opt.laststatus = 2
vim.opt.backspace = { "start", "eol", "indent" }
vim.opt.listchars = { tab = "→ ", trail = "-", nbsp = "+" }
