return {
	"stevearc/conform.nvim",
	event = { "BufWritePre" },

	init = function() -- makes sure the formatters by installed
		local registry = require("mason-registry")
		for _, name in ipairs({ "prettier", "ruff", "shfmt", "stylua", "taplo", "clang-format" }) do
			local pkg = registry.get_package(name)
			if not pkg:is_installed() and not pkg:is_installing() then
				pkg:install()
			end
		end
	end,

	---@module "conform"
	---@type conform.setupOpts
	opts = {
		format_on_save = {
			timeout_ms = 500,
			lsp_format = "fallback",
		},
		formatters_by_ft = {
			lua = { "stylua" },
			python = { "ruff_format" },
			sh = { "shfmt" },
			bash = { "shfmt" },
			zsh = { "shfmt" },
			c = { "clang-format" },
			cpp = { "clang-format" },
			toml = { "taplo" },
			javascript = { "prettier" },
			javascriptreact = { "prettier" },
			typescript = { "prettier" },
			typescriptreact = { "prettier" },
			json = { "prettier" },
			jsonc = { "prettier" },
			css = { "prettier" },
			scss = { "prettier" },
			html = { "prettier" },
			yaml = { "prettier" },
			markdown = { "prettier" },
		},
	},
	keys = {
		{
			"<leader>cf",
			function()
				require("conform").format({ async = true, lsp_format = "fallback" })
			end,
			mode = "",
			desc = "Format buffer",
		},
	},
}
