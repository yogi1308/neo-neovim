local M = {}

local path = vim.fn.stdpath("state") .. "/colorscheme"
local default = "github_dark_high_contrast"

function M.setup()
	local theme = vim.fn.filereadable(path) == 1
		and vim.fn.readfile(path)[1]
		or default

	local ok = pcall(vim.cmd.colorscheme, theme)

	if not ok then
		vim.cmd.colorscheme(default)
	end

	vim.api.nvim_create_autocmd("VimLeavePre", {
		callback = function()
			if vim.g.colors_name then
				vim.fn.writefile({ vim.g.colors_name }, path)
			end
		end,
	})
end

return M