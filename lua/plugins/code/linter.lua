return {
	"mfussenegger/nvim-lint",

	init = function() -- install linters via Mason
		require("helpers").install_mason({ "shellcheck", "markdownlint-cli2" })
	end,

	config = function() -- configure linters on open/save
		local lint = require("lint")
		lint.linters_by_ft = {
			sh = { "shellcheck" },
			bash = { "shellcheck" },
			markdown = { "markdownlint-cli2" },
		}
		vim.api.nvim_create_autocmd({ "BufReadPost", "BufWritePost" }, {
			callback = function() lint.try_lint() end,
		})
	end,
}
