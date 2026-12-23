-- Vervollständigung aus LSP, Pfaden, Snippets und offenen Dateien
-- Nur Release-Tags: Dafür lädt blink den fertig gebauten Teil von GitHub (braucht curl aus flake.nix)
vim.pack.add({ { src = "https://github.com/saghen/blink.cmp", version = vim.version.range("1") } })

require("blink.cmp").setup({
    -- Ctrl+y übernimmt, Ctrl+n und Ctrl+p wählen, Ctrl+e schliesst, Ctrl+Leertaste öffnet
    keymap = { preset = "default" },
    completion = {
        documentation = { auto_show = true, auto_show_delay_ms = 300 },
    },
    signature = { enabled = true },
    sources = {
        default = { "lazydev", "lsp", "path", "snippets", "buffer" },
        providers = {
            lazydev = { name = "LazyDev", module = "lazydev.integrations.blink", score_offset = 100 },
        },
    },
})
