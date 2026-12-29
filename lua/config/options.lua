vim.opt.number = true
vim.opt.relativenumber = true
vim.opt.tabstop = 4
vim.opt.shiftwidth = 4
vim.opt.expandtab = true
vim.opt.signcolumn = "yes"
vim.opt.winborder = "rounded"
vim.opt.cmdheight = 0 -- cmdline and messages take over the statusline row instead of reserving their own
vim.opt.swapfile = false

vim.g.mapleader = " "
vim.g.netrw_banner = 0

vim.cmd.colorscheme("cestari-dark")
vim.opt.guicursor:append("a:Cursor") -- without a group the terminal picks the cursor color, not the theme
vim.opt.fillchars:append({ diff = "╱" }) -- VS Code-like hatching on diff filler lines
