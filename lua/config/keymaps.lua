-- Allgemeine Tasten. Tasten von Plugins stehen in plugin/<name>.lua
-- Visuell immer "x" statt "v": "v" gilt auch in Snippet-Platzhaltern und fängt dort Buchstaben ab
local map = vim.keymap.set

-- Lua ausprobieren
map("n", "<leader><leader>x", "<cmd>source %<CR>", { desc = "Datei ausführen" })
map("x", "<leader>x", ":lua<CR>", { desc = "Auswahl als Lua ausführen" })

-- Modus verlassen
map("i", "jk", "<Esc>", { desc = "Insert-Modus verlassen" })
map("i", "kj", "<Esc>", { desc = "Insert-Modus verlassen" })

-- Bewegen
-- Schweizer Tastatur: ü und ¨ liegen auf den Tasten von [ und ]
map("n", "ü", "[", { remap = true })
map("n", "¨", "]", { remap = true })
map("n", "<BS>", "^", { desc = "Zum ersten Zeichen der Zeile" })
-- Bei umbrochenen Zeilen sichtbare Zeilen zählen, ausser mit Anzahl (5j)
map({ "n", "x" }, "j", "v:count == 0 ? 'gj' : 'j'", { expr = true, silent = true, desc = "Nach unten" })
map({ "n", "x" }, "k", "v:count == 0 ? 'gk' : 'k'", { expr = true, silent = true, desc = "Nach oben" })
map("n", "n", "nzzzv", { silent = true, desc = "Nächster Treffer, zentriert" })
map("n", "N", "Nzzzv", { silent = true, desc = "Vorheriger Treffer, zentriert" })
map("n", "<leader>nh", "<cmd>nohlsearch<CR>", { desc = "Suchmarkierung löschen" })

-- Bearbeiten
map("n", "J", "'mz' . v:count1 . 'J`z'", { expr = true, desc = "Zeilen verbinden, Cursor bleibt" })
map("x", "J", ":m '>+1<CR>gv=gv", { silent = true, desc = "Zeilen nach unten schieben" })
map("x", "K", ":m '<-2<CR>gv=gv", { silent = true, desc = "Zeilen nach oben schieben" })
map("x", "<", "<gv", { desc = "Ausrücken, Auswahl bleibt" })
map("x", ">", ">gv", { desc = "Einrücken, Auswahl bleibt" })
map({ "n", "x" }, "<leader>y", '"+y', { desc = "In System-Zwischenablage kopieren" })
map(
    "n",
    "<C-h>",
    [[:%s/\<<C-r><C-w>\>/<C-r><C-w>/gI<Left><Left><Left>]],
    { desc = "Wort unter dem Cursor überall ersetzen" }
)

-- Tabs
map("n", "<leader>to", "<cmd>tabnew<CR>", { desc = "Neuer Tab" })
map("n", "<leader>tx", "<cmd>tabclose<CR>", { desc = "Tab schliessen" })
map("n", "<leader>tn", "<cmd>tabnext<CR>", { desc = "Nächster Tab" })
map("n", "<leader>tp", "<cmd>tabprevious<CR>", { desc = "Vorheriger Tab" })
map("n", "<leader>tf", "<cmd>tabnew %<CR>", { desc = "Datei in neuem Tab öffnen" })

-- Fenster
map("n", "<leader>sv", "<C-w>v", { desc = "Vertikal teilen" })
map("n", "<leader>sh", "<C-w>s", { desc = "Horizontal teilen" })
map("n", "<leader>se", "<C-w>=", { desc = "Alle gleich gross" })
map("n", "<leader>sx", "<cmd>close<CR>", { desc = "Fenster schliessen" })

-- Fehler und Warnungen. Alle Meldungen: ]d und [d (eingebaut)
map("n", "<leader>e", vim.diagnostic.open_float, { desc = "Fehler anzeigen" })
map("n", "]e", function()
    vim.diagnostic.jump({ count = vim.v.count1, severity = vim.diagnostic.severity.ERROR })
end, { desc = "Nächster Fehler" })
map("n", "[e", function()
    vim.diagnostic.jump({ count = -vim.v.count1, severity = vim.diagnostic.severity.ERROR })
end, { desc = "Vorheriger Fehler" })

-- Nur in Dateien mit Sprachserver
-- Eingebaut: K (Hilfe), grr (Referenzen), gri (Implementierung), grt (Typ), gO (Symbole), Ctrl+s (Parameter, Insert)
vim.api.nvim_create_autocmd("LspAttach", {
    group = vim.api.nvim_create_augroup("user_lsp_keymaps", { clear = true }),
    callback = function(ev)
        local function lsp_map(mode, lhs, rhs, desc)
            map(mode, lhs, rhs, { buffer = ev.buf, desc = desc })
        end

        lsp_map("n", "gd", vim.lsp.buf.definition, "Zur Definition")
        lsp_map("n", "gD", vim.lsp.buf.declaration, "Zur Deklaration")
        lsp_map("n", "<leader>rn", vim.lsp.buf.rename, "Umbenennen")
        lsp_map({ "n", "x" }, "<leader>ca", vim.lsp.buf.code_action, "Code Action")
        lsp_map("n", "<leader>cs", vim.lsp.buf.signature_help, "Parameter anzeigen")
        lsp_map("n", "<leader>ch", function()
            local filter = { bufnr = ev.buf }
            vim.lsp.inlay_hint.enable(not vim.lsp.inlay_hint.is_enabled(filter), filter)
        end, "Typhinweise an/aus")
        lsp_map("n", "<leader>ci", "<cmd>checkhealth vim.lsp<CR>", "Info zum Sprachserver")
        lsp_map("n", "<leader>cr", "<cmd>lsp restart<CR>", "Sprachserver neu starten")
    end,
})
