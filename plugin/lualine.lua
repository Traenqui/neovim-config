vim.pack.add({ "https://github.com/nvim-lualine/lualine.nvim" })

vim.o.showmode = false -- steht schon in der Statuszeile

require("lualine").setup({
    options = { globalstatus = true },
    sections = {
        lualine_a = { "mode" },
        lualine_b = { "branch", "diff", "diagnostics" },
        lualine_c = { { "filename", path = 1 } },
        lualine_x = { "filetype" },
        lualine_y = { "location" },
        lualine_z = { "lsp_status" },
    },
    extensions = { "oil", "quickfix", "trouble" },
})
