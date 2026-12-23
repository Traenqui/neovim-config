-- fzf, ripgrep und fd kommen aus flake.nix
vim.pack.add({ "https://github.com/ibhagwan/fzf-lua" })

local fzf = require("fzf-lua")
fzf.setup({})
fzf.register_ui_select() -- auch für Code Actions und andere Auswahllisten

local map = vim.keymap.set
map("n", "<leader>ff", fzf.files, { desc = "Dateien" })
map("n", "<leader>fg", fzf.live_grep, { desc = "Text im Projekt" })
map("n", "<leader>fw", fzf.grep_cword, { desc = "Wort unter dem Cursor" })
map("n", "<leader>fb", fzf.buffers, { desc = "Offene Dateien" })
map("n", "<leader>fr", fzf.oldfiles, { desc = "Zuletzt geöffnet" })
map("n", "<leader>fs", fzf.lsp_document_symbols, { desc = "Symbole in der Datei" })
map("n", "<leader>fS", fzf.lsp_live_workspace_symbols, { desc = "Symbole im Projekt" })
map("n", "<leader>fd", fzf.diagnostics_workspace, { desc = "Fehler und Warnungen" })
map("n", "<leader>fh", fzf.helptags, { desc = "Neovim-Hilfe" })
map("n", "<leader>fk", fzf.keymaps, { desc = "Tasten" })
map("n", "<leader>f.", fzf.resume, { desc = "Letzte Suche fortsetzen" })
