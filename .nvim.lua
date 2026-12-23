-- Nur für dieses Projekt, wird über 'exrc' aus init.lua geladen.
-- Nach jeder Änderung einmal neu bestätigen: Datei öffnen, dann :trust

local function is_devenv(bufnr)
    local name = vim.fs.basename(vim.api.nvim_buf_get_name(bufnr))
    return name == "devenv.nix" or name == "devenv.local.nix"
end

-- devenv.nix: eigener nixd, der die devenv-Optionen kennt (languages, services …)
vim.lsp.config("devenv", {
    cmd = { "nixd" },
    filetypes = { "nix" },
    root_dir = function(bufnr, on_dir)
        if is_devenv(bufnr) then
            on_dir(vim.fs.root(bufnr, "devenv.nix"))
        end
    end,
    settings = { nixd = { formatting = { command = { "alejandra" } } } },
    -- Optionen erst beim Öffnen einer devenv.nix abfragen, damit Neovim sonst schnell startet
    before_init = function(_, config)
        local ok, res = pcall(function()
            return vim.system({ "devenv", "lsp", "--print-config" }, { cwd = config.root_dir, text = true }):wait()
        end)
        if not ok or res.code ~= 0 then
            vim.notify("devenv lsp --print-config ist fehlgeschlagen, keine devenv-Vorschläge", vim.log.levels.WARN)
            return
        end
        for key, value in pairs(vim.json.decode(res.stdout).nixd) do
            config.settings.nixd[key] = value
        end
    end,
})
vim.lsp.enable("devenv")

-- Alle anderen Nix-Dateien: weiterhin nixd mit den NixOS-Optionen aus lsp/nixd.lua
vim.lsp.config("nixd", {
    root_dir = function(bufnr, on_dir)
        if not is_devenv(bufnr) then
            on_dir(vim.fs.root(bufnr, { "flake.nix", ".git" }))
        end
    end,
})

-- Lua: Server kommt aus devenv.nix, Neovim also in der aktiven devenv-Umgebung starten
vim.lsp.config("lua_ls", {
    cmd = { "lua-language-server" },
    filetypes = { "lua" },
    root_markers = { ".luarc.json", ".git" },
    settings = {
        Lua = {
            runtime = { version = "LuaJIT" },
            -- Damit "vim" und die Neovim-API bekannt sind
            workspace = { library = { vim.env.VIMRUNTIME }, checkThirdParty = false },
            telemetry = { enable = false },
        },
    },
})
vim.lsp.enable("lua_ls")
