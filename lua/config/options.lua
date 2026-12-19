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
vim.api.nvim_create_autocmd({ "TextChanged", "FocusLost" }, {
	callback = function()
		if vim.bo.modified and vim.bo.buftype == "" and not vim.bo.readonly and vim.fn.expand("%") ~= "" then
			vim.cmd("update")
		end
	end,
})
