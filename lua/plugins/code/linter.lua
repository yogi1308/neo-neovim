return {
	"mfussenegger/nvim-lint",

	init = function() -- install linters via Mason
		for _, name in ipairs({ "shellcheck", "markdownlint-cli2" }) do
			local pkg = require("mason-registry").get_package(name)
			if not pkg:is_installed() and not pkg:is_installing() then pkg:install() end
		end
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
