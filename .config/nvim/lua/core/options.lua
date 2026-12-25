vim.wo.number = true
vim.wo.relativenumber = true
vim.wo.cursorline = true

vim.o.laststatus = 2
vim.o.showtabline = 1
vim.o.showcmd = false
vim.o.showmode = false

vim.o.backup = false
vim.o.swapfile = false

vim.wo.list = true
vim.o.listchars = "tab:!·,trail:-,eol:¶"
vim.o.fileformat = "unix"

vim.o.shortmess = vim.o.shortmess .. "F"

vim.o.mouse = "niv"
vim.o.spelllang = "es"
vim.o.clipboard = "unnamedplus"

vim.wo.wrap = false

vim.o.winborder = "single"

vim.o.foldlevel = 99
vim.o.foldlevelstart = 99
vim.o.foldmethod = "indent"
vim.o.foldexpr = vim.treesitter.foldexpr
vim.o.foldtext = ""
