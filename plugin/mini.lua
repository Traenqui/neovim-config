vim.pack.add({
    { src = "https://github.com/nvim-mini/mini.pairs", version = vim.version.range("*") },
    { src = "https://github.com/nvim-mini/mini.surround", version = vim.version.range("*") },
})

-- Klammern und Anführungszeichen automatisch schliessen
require("mini.pairs").setup()

-- sa setzen, sd löschen, sr ersetzen, zum Beispiel saiw" oder sr"'
require("mini.surround").setup()
