-- Aufbau:
--   lua/config/      Optionen, allgemeine Tasten, Autobefehle, LSP
--   plugin/          eine Datei pro Plugin samt Tasten, lädt Neovim danach von selbst
--   lsp/             Einstellungen der Sprachserver
--   after/ftplugin/  Einstellungen je Dateityp

-- Vor allen Tasten setzen, auch vor denen der Plugins
vim.g.mapleader = " "
vim.g.maplocalleader = ","

require("config.options")
require("config.keymaps")
require("config.autocmds")
require("config.lsp")
