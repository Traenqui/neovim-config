-- Einstellungen je Dateityp stehen in after/ftplugin/<typ>.lua
local group = vim.api.nvim_create_augroup("user", { clear = true })

vim.api.nvim_create_autocmd("TextYankPost", {
    group = group,
    desc = "Kopierten Text kurz hervorheben",
    callback = function()
        vim.hl.on_yank()
    end,
})
