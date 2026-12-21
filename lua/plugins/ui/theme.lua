return {
	{
		"folke/tokyonight.nvim",
		lazy = true,
		---@module "tokyonight"
		---@type tokyonight.Config
		opts = {},
	},
	-- {
	-- 	"nyoom-engineering/oxocarbon.nvim",
	-- 	build = false,
	-- },
	{
		"projekt0n/github-nvim-theme",
		name = "github-theme",
		config = function()
			if not package.loaded["matugen"] then vim.cmd.colorscheme("github_dark_high_contrast") end
		end,
	},
	{
		"olimorris/onedarkpro.nvim",
		lazy = true,
	},
	-- { "EdenEast/nightfox.nvim" },
	-- { "ayu-theme/ayu-vim" },
	-- { "catppuccin/nvim", name = "catppuccin", priority = 1000 },
	-- {
	-- 	"Peanutt42/github-dark-contrast-theme.nvim",
	-- 	lazy = false,
	-- 	priority = 1000,
	-- 	config = function()
	-- 		vim.cmd("colorscheme github_dark_contrast")
	-- 	end,
	-- },
	-- {
	-- 	"SpicySyntax/gh-dark-high-contrast.nvim",
	-- 	lazy = false,
	-- 	priority = 1000,
	-- 	config = function()
	-- 		vim.cmd("colorscheme gh-dark-high-contrast.nvim.nvim")
	-- 	end,
	-- },
}
