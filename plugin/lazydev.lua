-- Vorschläge für die Funktionen installierter Plugins, sobald sie mit require() geladen werden
vim.pack.add({ { src = "https://github.com/folke/lazydev.nvim", version = vim.version.range("1") } })

require("lazydev").setup({
    -- Nur in Neovim-Configs, nicht in anderen Lua-Projekten wie Hyprland
    enabled = function(root_dir)
        return vim.uv.fs_stat(root_dir .. "/init.lua") ~= nil
    end,
})
