vim.g.mapleader = " "
vim.g.maplocalleader = "\\"

-- Load project-local .nvimrc/.exrc/.nvim.lua from the current directory
vim.o.exrc = true

-- Tab settings
vim.cmd("set expandtab") -- use spaces instead of tabs
vim.cmd("set tabstop=4") -- tab = 4 spaces
vim.cmd("set softtabstop=4") -- backspace deletes 4 spaces
vim.cmd("set shiftwidth=4") -- indent = 4 spaces

-- Show inline diagnostics
vim.diagnostic.config({ virtual_text = true })

-- Line numbers
vim.opt.number = true
vim.opt.relativenumber = true

-- Disable line wrap
vim.o.wrap = false

-- Enable 24-bit color
vim.opt.termguicolors = true

-- Highlight briefly on yank
vim.api.nvim_create_autocmd("TextYankPost", {
	callback = function()
		vim.hl.hl_op({ higroup = "Visual", timeout = 150 })
	end,
})

-- adds borders which is picked up by blink.cmp. without this blink.cmp loses its borders
vim.o.winborder = "rounded"

-- Auto-save
vim.o.autowriteall = true
vim.api.nvim_create_autocmd({ "TextChanged", "FocusLost", "InsertLeave" }, {
	callback = function()
		if vim.bo.modified and vim.bo.buftype == "" and not vim.bo.readonly and vim.fn.expand("%") ~= "" then
			vim.cmd("update")
		end
	end,
})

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

-- Open terminal in bottom split (40% height)
vim.keymap.set("n", "<leader>tt", function()
	vim.cmd("botright split")
	vim.cmd("resize " .. math.floor(vim.o.lines * 0.4))
	vim.cmd("terminal")
	vim.cmd("startinsert")
end, { desc = "Open terminal" })


-- REQUIRED BY TINY-CMDLINE.NVIM
-- Enable native UI2
require("vim._core.ui2").enable({})
