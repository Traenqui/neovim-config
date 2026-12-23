-- Parser werden beim ersten Start gebaut, tree-sitter und gcc kommen aus flake.nix
local languages = {
    "bash",
    "c_sharp",
    "css",
    "diff",
    "gitcommit",
    "html",
    "javascript",
    "json",
    "lua",
    "markdown",
    "markdown_inline",
    "nix",
    "query",
    "toml",
    "tsx",
    "typescript",
    "vim",
    "vimdoc",
    "yaml",
}

local group = vim.api.nvim_create_augroup("treesitter", { clear = true })

-- Parser müssen zur Plugin-Version passen, muss vor vim.pack.add() stehen
vim.api.nvim_create_autocmd("PackChanged", {
    group = group,
    callback = function(ev)
        if ev.data.spec.name == "nvim-treesitter" and ev.data.kind == "update" then
            if not ev.data.active then
                vim.cmd.packadd("nvim-treesitter")
            end
            vim.cmd("TSUpdate")
        end
    end,
})

vim.pack.add({ { src = "https://github.com/nvim-treesitter/nvim-treesitter", version = "main" } })

require("nvim-treesitter").install(languages)

vim.api.nvim_create_autocmd("FileType", {
    group = group,
    callback = function(ev)
        -- Ohne Parser bleibt es bei den eingebauten Farben
        if not pcall(vim.treesitter.start, ev.buf) then
            return
        end
        local lang = vim.treesitter.language.get_lang(ev.match)
        if lang and vim.treesitter.query.get(lang, "indents") then
            vim.bo[ev.buf].indentexpr = "v:lua.require'nvim-treesitter'.indentexpr()"
        end
    end,
})
