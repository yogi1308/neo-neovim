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
}
