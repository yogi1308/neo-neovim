return {
	"vim-test/vim-test",
	init = function()
		vim.g["test#strategy"] = "neovim_sticky"
		vim.g["test#neovim#term_position"] = "botright 15"
	end,
	keys = {
		{ "<leader>tn", "<cmd>TestNearest<cr>", desc = "Test nearest" },
		{ "<leader>tf", "<cmd>TestFile<cr>", desc = "Test file" },
		{ "<leader>ts", "<cmd>TestSuite<cr>", desc = "Test suite" },
		{ "<leader>tl", "<cmd>TestLast<cr>", desc = "Test last" },
	},
}
