-- Highlight briefly on yank
vim.api.nvim_create_autocmd("TextYankPost", {
	callback = function() vim.hl.hl_op({ higroup = "Visual", timeout = 150 }) end,
})

-- Auto-save
vim.api.nvim_create_autocmd({ "TextChanged", "FocusLost", "InsertLeave" }, {
	callback = function()
		if vim.bo.modified and vim.bo.buftype == "" and not vim.bo.readonly and vim.fn.expand("%") ~= "" then
			vim.cmd("silent update")
		end
	end,
})
