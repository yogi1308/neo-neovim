return {
	{
		"kosayoda/nvim-lightbulb",
		event = "LspAttach",
		---@module "nvim-lightbulb"
		---@type NvimLightbulb.Config
		opts = {
			priority = 20,
			sign = { enabled = true, text = "💡" },
			virtual_text = { enabled = false },
			autocmd = {
				enabled = true,
				updatetime = 200,
				events = { "CursorMoved", "CursorMovedI", "CursorHold", "CursorHoldI", "TextChanged", "TextChangedI" },
			},
		},
	},
	{
		"prjctimg/p5.nvim",
		dependencies = {
			"nvim-lua/plenary.nvim",
		},
		build = "./scripts/install-p5d.sh",
		keys = {
			{ "<leader>p5", "<cmd>P5<cr>", desc = "p5: open menu" },
			{ "<leader>pc", "<cmd>P5 create ", desc = "p5: create sketchspace" },
			{ "<leader>ps", "<cmd>P5 setup<cr>", desc = "p5: setup assets in current dir" },
			{ "<leader>pv", "<cmd>P5 server<cr>", desc = "p5: toggle dev server" },
			{ "<leader>pd", "<cmd>P5 cdp<cr>", desc = "p5: toggle CDP DevTools" },
			{ "<leader>pD", "<cmd>P5 docs<cr>", desc = "p5: search docs" },
			{ "<leader>pi", "<cmd>P5 install ", desc = "p5: install library" },
			{ "<leader>pu", "<cmd>P5 uninstall ", desc = "p5: uninstall library" },
			{ "<leader>pU", "<cmd>P5 update<cr>", desc = "p5: update libraries" },
			{ "<leader>pg", "<cmd>P5 gist ", desc = "p5: create/sync gist" },
			{ "<leader>pG", "<cmd>P5 gist sync<cr>", desc = "p5: gist sync" },
		},
		config = function()
			require("p5").setup({})
		end,
	},
}
-- TODO: also consider diffview.nvim
