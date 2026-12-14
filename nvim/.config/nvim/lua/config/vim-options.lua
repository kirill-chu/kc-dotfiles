vim.cmd("set expandtab")
vim.cmd("set tabstop=2")
vim.cmd("set softtabstop=2")
vim.cmd("set shiftwidth=2")

vim.g.mapleader = "\\"

-- user system clipboard by default
vim.opt.clipboard:append("unnamedplus")

vim.opt.autochdir = true
vim.opt.number = true
vim.opt.termguicolors = true

vim.opt.wrap = true
vim.opt.linebreak = true
vim.opt.breakindent = true

-- searching
vim.opt.ignorecase = true
vim.opt.smartcase = true

-- spelling
vim.opt.spell = false
vim.opt.spelllang = {"en_us", "ru"}
vim.opt.spelloptions = "camel"

