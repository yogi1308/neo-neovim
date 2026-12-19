return {
	{
		"nvim-lualine/lualine.nvim",
		dependencies = { "nvim-tree/nvim-web-devicons" },
		opts = {},
	},
	{ "rcarriga/nvim-notify" },
	{
		"sphamba/smear-cursor.nvim",
		---@module "smear_cursor"
		---@type SmearCursor.Config
		opts = {},
	},
	{
		"karb94/neoscroll.nvim",
		opts = {},
	},
	{
		"rachartier/tiny-cmdline.nvim",
		config = function()
			vim.o.cmdheight = 0
			require("tiny-cmdline").setup({
				native_types = {},
				menu_col_offset = 1,
				title = {
					enabled = true,
				},
			})
		end,
	},
}
