-- Display line numbers
vim.opt.number = true
vim.opt.relativenumber = true

vim.opt.scrolloff = 10

-- Paragraphs and Tabs
vim.opt.tabstop = 4
vim.opt.softtabstop = 4
vim.opt.shiftwidth = 4
vim.opt.expandtab = true

vim.opt.wrap = false -- paragraphs don't wrap

-- Behaviour
vim.opt.virtualedit = "block" -- allows highlighting empty cells in visual block mode
vim.opt.inccommand = "split" -- substitution command displays preview in split

-- Backups
vim.opt.swapfile = false
vim.opt.backup = false

-- Render
-- vim.cmd [[
--     highlight Normal guibg=none
--     highlight NormalNC guibg=none
--     highlight LineNr guibg=none
--     highlight SignColumn guibg=none
-- ]]
vim.opt.conceallevel = 2
vim.opt.termguicolors = true

vim.opt.colorcolumn = "80"
vim.opt.signcolumn = "yes"

vim.o.winborder = "single"

-- Window Splitting
vim.opt.splitbelow = true
vim.opt.splitright = true
