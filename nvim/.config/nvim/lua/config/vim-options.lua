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

vim.opt.list = true
vim.opt.listchars = {
  lead = "·",
  tab = "→ ",
  trail = "•",
}

-- PEP 8 (4 spaces instead of 8)
vim.g.python_indent = {
  open_paren = "shiftwidth()",
  nested_paren = "shiftwidth()",
  continue = "shiftwidth()",
  closed_paren_align_last_line = false,
}
