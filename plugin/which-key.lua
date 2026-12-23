vim.pack.add({ { src = "https://github.com/folke/which-key.nvim", version = vim.version.range("3") } })

local which_key = require("which-key")

which_key.setup({ preset = "helix" })
which_key.add({
    { "<leader>c", group = "Code" },
    { "<leader>f", group = "Suchen" },
    { "<leader>g", group = "Git" },
    { "<leader>s", group = "Fenster" },
    { "<leader>t", group = "Tabs" },
    { "<leader>x", group = "Listen" },
})
