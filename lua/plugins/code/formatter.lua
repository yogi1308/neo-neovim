return {
	"stevearc/conform.nvim",
	event = { "BufWritePre" },

	init = function() -- makes sure the formatters are installed
		require("helpers").install_mason({ "prettier", "ruff", "shfmt", "stylua", "taplo", "clang-format" })
	end,

	---@module "conform"
	---@type conform.setupOpts
	opts = {
		format_on_save = {
			timeout_ms = 500,
			lsp_format = "fallback",
		},
		formatters = {
			["clang-format"] = {
				prepend_args = { "--style={BasedOnStyle: LLVM, AllowShortFunctionsOnASingleLine: All}" },
			},
			stylua = {
				prepend_args = { "--collapse-simple-statement", "Always" },
			},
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
			function() require("conform").format({ async = true, lsp_format = "fallback" }) end,
			mode = "",
			desc = "Format buffer",
		},
	},
}
