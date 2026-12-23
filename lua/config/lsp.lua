-- Einstellungen der Server stehen in lsp/<name>.lua, projekteigene Server in .nvim.lua
vim.diagnostic.config({ virtual_text = true, severity_sort = true })

vim.lsp.enable({ "nixd" })
