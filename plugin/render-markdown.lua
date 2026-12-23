-- Markdown direkt im Editor darstellen. In der Cursorzeile und im Insert-Modus steht der Rohtext
vim.pack.add({
    { src = "https://github.com/MeanderingProgrammer/render-markdown.nvim", version = vim.version.range("8") },
})

require("render-markdown").setup({
    -- Vorschläge für Checkboxen und Callouts, blink.cmp nutzt sie über den LSP
    completions = { lsp = { enabled = true } },
})

vim.keymap.set("n", "<leader>m", "<cmd>RenderMarkdown toggle<CR>", { desc = "Markdown-Darstellung an/aus" })
