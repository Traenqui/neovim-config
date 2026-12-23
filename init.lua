vim.g.mapleader = " "
vim.g.maplocalleader = ","

-- Optionen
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

-- Vervollständigung beim Tippen: zuerst LSP, dann Wörter aus offenen Dateien
vim.o.autocomplete = true
vim.o.complete = "o,.,w,b"
vim.o.completeopt = "menuone,noselect,popup,fuzzy"

-- Tasten
local map = vim.keymap.set
map("i", "jk", "<Esc>", { desc = "Insert-Modus verlassen" })
map("n", "<leader>nh", "<cmd>nohlsearch<CR>", { desc = "Suchmarkierung löschen" })
map("n", "ü", "[", { remap = true })
map("n", "+", "]", { remap = true })
map("v", "J", ":m '>+1<CR>gv=gv", { desc = "Zeilen nach unten schieben" })
map("v", "K", ":m '<-2<CR>gv=gv", { desc = "Zeilen nach oben schieben" })
map("v", "<", "<gv")
map("v", ">", ">gv")
map({ "n", "v" }, "<leader>y", '"+y', { desc = "In System-Zwischenablage kopieren" })
map("n", "<leader>sv", "<C-w>v", { desc = "Vertikal teilen" })
map("n", "<leader>sh", "<C-w>s", { desc = "Horizontal teilen" })

-- Projekteigene .nvim.lua laden, Neovim fragt pro Datei zuerst nach Vertrauen (:trust)
vim.o.exrc = true

local group = vim.api.nvim_create_augroup("user", { clear = true })

vim.api.nvim_create_autocmd("TextYankPost", {
    group = group,
    callback = function()
        vim.hl.on_yank()
    end,
})

vim.api.nvim_create_autocmd("FileType", {
    group = group,
    pattern = "nix",
    callback = function()
        vim.bo.shiftwidth = 2
        vim.bo.tabstop = 2
        vim.bo.softtabstop = 2
    end,
})

-- LSP: Server-Einstellungen liegen in lsp/<name>.lua, projekteigene Server in .nvim.lua
vim.diagnostic.config({ virtual_text = true, severity_sort = true })
vim.lsp.enable({ "nixd" })

-- Neovim bringt schon mit: K (Hilfe), grn (Rename), gra (Code Action), grr (Referenzen)
vim.api.nvim_create_autocmd("LspAttach", {
    group = group,
    callback = function(ev)
        vim.lsp.completion.enable(true, ev.data.client_id, ev.buf, { autotrigger = true })
        map("n", "gd", vim.lsp.buf.definition, { buffer = ev.buf, desc = "Zur Definition" })
        map("n", "<leader>rn", vim.lsp.buf.rename, { buffer = ev.buf, desc = "Umbenennen" })
        map("n", "<leader>cf", vim.lsp.buf.format, { buffer = ev.buf, desc = "Formatieren" })
        map("n", "<leader>e", vim.diagnostic.open_float, { buffer = ev.buf, desc = "Fehler anzeigen" })
    end,
})
