return {
	{
		"MagicDuck/grug-far.nvim",
		config = function()
			local grug = require("grug-far")

			grug.setup({})

			-- Project-wide search and replace
			vim.keymap.set("n", "<leader>sr", function()
				grug.open()
			end, { desc = "Search and replace" })

			vim.keymap.set("x", "<leader>sw", function()
				require("grug-far").with_visual_selection()
			end, { desc = "Search selected text" })
		end,
	},
}
