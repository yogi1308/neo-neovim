vim.g.mapleader = " "
vim.g.maplocalleader = "\\"

-- Load project-local .nvimrc/.exrc/.nvim.lua from the current directory
vim.opt.exrc = true

-- Tab settings
vim.opt.expandtab = true -- use spaces instead of tabs
vim.opt.tabstop = 4 -- tab = 4 spaces
vim.opt.softtabstop = 4 -- backspace deletes 4 spaces
vim.opt.shiftwidth = 4 -- indent = 4 spaces

-- Show inline diagnostics
vim.diagnostic.config({ virtual_text = true })

-- Line numbers
vim.opt.number = true
vim.opt.relativenumber = true

-- Disable line wrap
vim.opt.wrap = false

-- Enable 24-bit color
vim.opt.termguicolors = true

-- adds borders which is picked up by blink.cmp. without this blink.cmp loses its borders
vim.opt.winborder = "rounded"

-- Auto-save
vim.opt.autowriteall = true

-- Persistent undo history across sessions
vim.opt.undofile = true

-- Keep cursor 10 lines from top/bottom edge when scrolling
vim.opt.scrolloff = 10

-- Always reserve space for signs (diagnostics, Git changes, etc.). Without this the text shifts when they appear
vim.opt.signcolumn = "yes"

-- Open horizontal splits below the current window. Opens above by default
vim.opt.splitbelow = true

-- Case-insensitive search by default
vim.opt.ignorecase = true

-- Make searches case-sensitive when uppercase letters are used
vim.opt.smartcase = true

-- Use ripgrep for :grep and parse file:line:col:match output
vim.opt.grepprg = "rg --vimgrep --smart-case"
vim.opt.grepformat = "%f:%l:%c:%m"

-- Only suppress messages that are still visible on screen with cmdheight=0
-- W: no "written" message on autosave (:update), u: no undo/redo change messages
vim.opt.shortmess:append("Wu")

-- REQUIRED BY TINY-CMDLINE.NVIM
-- Enable native UI2
require("vim._core.ui2").enable({})
vim.opt.cmdheight = 0

-- Show pending commands/operators in the statusline instead of the hidden cmdline
vim.opt.showcmdloc = "statusline"
