-- Icons für fzf-lua, oil, which-key und lualine
vim.pack.add({ { src = "https://github.com/nvim-mini/mini.icons", version = vim.version.range("*") } })

require("mini.icons").setup()
require("mini.icons").mock_nvim_web_devicons() -- lualine kennt nur nvim-web-devicons
