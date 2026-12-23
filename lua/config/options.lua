vim.o.number = true
vim.o.relativenumber = true
vim.o.cursorline = true
vim.o.signcolumn = "yes"
vim.o.scrolloff = 5
vim.o.wrap = false
vim.o.breakindent = true
vim.o.list = true
vim.opt.listchars = { tab = "» ", trail = "·", nbsp = "␣" }

vim.o.expandtab = true
vim.o.shiftwidth = 4
vim.o.tabstop = 4
vim.o.softtabstop = 4

vim.o.ignorecase = true
vim.o.smartcase = true
vim.o.inccommand = "split"

vim.o.splitright = true
vim.o.splitbelow = true
vim.o.undofile = true
vim.o.swapfile = false

-- Projekteigene .nvim.lua laden, Neovim fragt pro Datei zuerst nach Vertrauen (:trust)
vim.o.exrc = true
