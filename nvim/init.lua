vim.g.mapleader = ' '

-- disable netrw (nvim-tree replaces it); must be set before plugins load
vim.g.loaded_netrw = 1
vim.g.loaded_netrwPlugin = 1

vim.opt.relativenumber = true
vim.opt.wrap = false
vim.opt.tabstop = 2
vim.opt.shiftwidth = 2
vim.opt.softtabstop = 2
vim.opt.expandtab = true
vim.opt.laststatus = 3   -- enable global statusline

-- load lazy.nvim
require("config.lazy")
