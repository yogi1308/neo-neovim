return {
	{
		"lewis6991/gitsigns.nvim",
		lazy = false,
		---@module "gitsigns"
		---@type Gitsigns.Config
		opts = {},
		keys = {
			{ "<leader>gs", "<cmd>Gitsigns stage_hunk<CR>", desc = "Gitsigns Stage hunk" },
			{ "<leader>gr", "<cmd>Gitsigns reset_hunk<CR>", desc = "Gitsigns Reset hunk" },
			{ "<leader>gp", "<cmd>Gitsigns preview_hunk<CR>", desc = "Gitsigns Preview hunk" },
			{ "<leader>gb", "<cmd>Gitsigns blame_line<CR>", desc = "Gitsigns Blame line" },
			{ "<leader>gd", "<cmd>Gitsigns diffthis<CR>", desc = "Gitsigns Diff this" },
			{ "<leader>gu", "<cmd>Gitsigns undo_stage_hunk<CR>", desc = "Undo stage hunk" },
			{ "<leader>gB", "<cmd>Gitsigns toggle_current_line_blame<CR>", desc = "Toggle line blame" },
		},
	},
	{
		"kdheepak/lazygit.nvim",
		lazy = false,
		cmd = {
			"LazyGit",
			"LazyGitConfig",
			"LazyGitCurrentFile",
			"LazyGitFilter",
			"LazyGitFilterCurrentFile",
		},
		-- optional for floating window border decoration
		dependencies = {
			"nvim-telescope/telescope.nvim",
			"nvim-lua/plenary.nvim",
		},
		keys = {
			{ "<leader>lg", "<cmd>LazyGit<CR>", desc = "LazyGit" },
		},
		config = function()
			require("telescope").load_extension("lazygit")
		end,
	},
}
