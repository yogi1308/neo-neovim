return {
	{
		"folke/tokyonight.nvim",
		lazy = false,
		priority = 1000,
		---@module "tokyonight"
		---@type tokyonight.Config
		opts = {},
	},
	{
		"nyoom-engineering/oxocarbon.nvim",
		build = false,
	},
	{
		"projekt0n/github-nvim-theme",
		name = "github-theme",
		config = function()
			vim.cmd.colorscheme("github_dark_high_contrast")
		end,
	},
	{
		"olimorris/onedarkpro.nvim",
		priority = 1000, -- Ensure it loads first
	},
	{ "EdenEast/nightfox.nvim" },
}
