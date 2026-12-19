return {
	{
		"lukas-reineke/indent-blankline.nvim",
		main = "ibl",
		opts = {
			indent = {
				char = "│",
				highlight = "IblIndent",
			},
			scope = { enabled = false, },
		},
		config = function(_, opts)
			vim.api.nvim_set_hl(0, "IblIndent", { fg = "#212327", })
			require("ibl").setup(opts)
		end,
	},
	{
		"nvim-mini/mini.indentscope",
		version = "*",
		event = "BufReadPost",
		opts = {
			symbol = "│",
			options = {
				try_as_border = true,
				priority = 1,
			},
		},
		config = function(_, opts)
			require("mini.indentscope").setup(opts)
			vim.api.nvim_set_hl(0, "MiniIndentscopeSymbol", { fg = "#00baff" })
			vim.api.nvim_set_hl(0, "IblIndent", { fg = "#212327" })
		end,
	},
}
