return {
	{
		"mason-org/mason-lspconfig.nvim",
		lazy = false,
		---@module "mason-lspconfig"
		---@type MasonLspconfigSettings
		opts = {
			automatic_enable = {
				exclude = { "taplo" },
			},
			ensure_installed = {
				"bashls",
				"clangd",
				"cssls",
				"eslint",
				"html",
				"hyprls",
				"jsonls",
				"lua_ls",
				"prismals",
				"ruff",
				"tailwindcss",
				"ty",
				"vtsls",
				"yamlls",
			},
		},
		dependencies = {
			{
				"mason-org/mason.nvim",
				---@module "mason"
				---@type MasonSettings
				opts = {},
			},
			"neovim/nvim-lspconfig",
		},
		keys = {
			{ "<leader>ma", "<cmd>Mason<CR>", desc = "Open Mason" },
		},
	},
}
