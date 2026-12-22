-- Highlight briefly on yank
vim.api.nvim_create_autocmd("TextYankPost", {
	callback = function() vim.hl.hl_op({ higroup = "Visual", timeout = 150 }) end,
})

-- Allow wrapping in markdown and plain text
vim.api.nvim_create_autocmd("FileType", {
	pattern = { "markdown", "text" },
	callback = function()
		vim.opt_local.wrap = true
	end,
})

-- Close non-file windows before quitting if no other file window remains
vim.api.nvim_create_autocmd("QuitPre", {
	callback = function()
		local cur = vim.api.nvim_get_current_win()
		if vim.bo[vim.api.nvim_win_get_buf(cur)].buftype ~= "" then return end
		local special = {}
		for _, win in ipairs(vim.api.nvim_list_wins()) do
			if win ~= cur then
				if vim.bo[vim.api.nvim_win_get_buf(win)].buftype == "" then return end
				table.insert(special, win)
			end
		end
		for _, win in ipairs(special) do
			vim.api.nvim_win_close(win, true)
		end
	end,
})

-- Auto-save
vim.api.nvim_create_autocmd({ "TextChanged", "FocusLost", "InsertLeave" }, {
	callback = function()
		if vim.bo.modified and vim.bo.buftype == "" and not vim.bo.readonly and vim.fn.expand("%") ~= "" then
			vim.cmd("silent update")
		end
	end,
})
