vim.pack.add({ { src = "https://github.com/lewis6991/gitsigns.nvim", version = vim.version.range("2") } })

local gitsigns = require("gitsigns")

gitsigns.setup({
    on_attach = function(bufnr)
        local function map(mode, lhs, rhs, desc)
            vim.keymap.set(mode, lhs, rhs, { buffer = bufnr, desc = desc })
        end

        -- Im Diff-Modus behalten ]c und [c ihre eingebaute Bedeutung
        map("n", "]c", function()
            if vim.wo.diff then
                vim.cmd.normal({ "]c", bang = true })
            else
                gitsigns.nav_hunk("next")
            end
        end, "Nächste Änderung")
        map("n", "[c", function()
            if vim.wo.diff then
                vim.cmd.normal({ "[c", bang = true })
            else
                gitsigns.nav_hunk("prev")
            end
        end, "Vorherige Änderung")

        map("n", "<leader>gp", gitsigns.preview_hunk, "Änderung anzeigen")
        map("n", "<leader>gs", gitsigns.stage_hunk, "Änderung stagen oder zurücknehmen")
        map("n", "<leader>gr", gitsigns.reset_hunk, "Änderung verwerfen")
        map("n", "<leader>gb", gitsigns.blame_line, "Wer hat die Zeile geändert")
        map("n", "<leader>gd", gitsigns.diffthis, "Datei mit Git vergleichen")
    end,
})
