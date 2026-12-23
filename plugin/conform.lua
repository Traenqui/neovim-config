-- Formatieren beim Speichern. alejandra kommt aus flake.nix, die übrigen Formatter aus dem Projekt
vim.pack.add({ { src = "https://github.com/stevearc/conform.nvim", version = vim.version.range("9") } })

local conform = require("conform")

conform.setup({
    formatters_by_ft = {
        css = { "prettier" },
        html = { "prettier" },
        javascript = { "prettier" },
        javascriptreact = { "prettier" },
        json = { "prettier" },
        lua = { "stylua" },
        nix = { "alejandra" },
        typescript = { "prettier" },
        typescriptreact = { "prettier" },
    },
    -- Ohne passenden Formatter übernimmt der Sprachserver, falls er es kann
    default_format_opts = { lsp_format = "fallback" },
    format_on_save = function()
        if vim.g.format_on_save ~= false then
            return { timeout_ms = 1000 }
        end
    end,
})

vim.keymap.set({ "n", "v" }, "<leader>cf", function()
    conform.format({ async = true })
end, { desc = "Formatieren" })

vim.keymap.set("n", "<leader>ct", function()
    vim.g.format_on_save = vim.g.format_on_save == false
    vim.notify("Formatieren beim Speichern: " .. (vim.g.format_on_save and "an" or "aus"))
end, { desc = "Formatieren beim Speichern an/aus" })
