vim.pack.add({ { src = "https://github.com/stevearc/oil.nvim", version = vim.version.range("2") } })

require("oil").setup({
    view_options = { show_hidden = true },
})

vim.keymap.set("n", "-", "<cmd>Oil<CR>", { desc = "Ordner der Datei öffnen" })
