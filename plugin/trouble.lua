-- Fehler, Symbole und Fundstellen als Liste
-- main statt Release: v3.7.1 wirft mit Neovim 0.12 Fehler beim Zeichnen der Listen
vim.pack.add({ { src = "https://github.com/folke/trouble.nvim", version = "main" } })

require("trouble").setup({})

local map = vim.keymap.set
map("n", "<leader>xx", "<cmd>Trouble diagnostics toggle<CR>", { desc = "Fehler im Projekt" })
map("n", "<leader>xb", "<cmd>Trouble diagnostics toggle filter.buf=0<CR>", { desc = "Fehler in der Datei" })
map("n", "<leader>xs", "<cmd>Trouble symbols toggle focus=false<CR>", { desc = "Symbole am Rand" })
map(
    "n",
    "<leader>xr",
    "<cmd>Trouble lsp toggle focus=false win.position=right<CR>",
    { desc = "Definition und Referenzen" }
)
map("n", "<leader>xq", "<cmd>Trouble qflist toggle<CR>", { desc = "Quickfix-Liste" })
