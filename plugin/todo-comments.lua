-- TODO, FIXME, HACK, NOTE und ähnliche Kommentare hervorheben und finden
vim.pack.add({
    { src = "https://github.com/nvim-lua/plenary.nvim" },
    { src = "https://github.com/folke/todo-comments.nvim", version = vim.version.range("1") },
})

local todo = require("todo-comments")

todo.setup({})

local map = vim.keymap.set
map("n", "]t", todo.jump_next, { desc = "Nächstes TODO" })
map("n", "[t", todo.jump_prev, { desc = "Vorheriges TODO" })
map("n", "<leader>ft", "<cmd>TodoFzfLua<CR>", { desc = "TODOs im Projekt" })
map("n", "<leader>xt", "<cmd>Trouble todo toggle<CR>", { desc = "TODOs im Projekt" })
