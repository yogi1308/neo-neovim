return {
	{
		"folke/which-key.nvim",
		event = "VeryLazy",
		---@module "which-key"
		---@type wk.Opts
		opts = {
			preset = "helix",
		},
	},
	{
		"folke/persistence.nvim",
		event = "BufReadPre", -- This ensures it only loads when you open a file
		---@module "persistence"
		---@type Persistence.Config
		opts = {},
		keys = {
			-- Restore the workspace for the current directory
			{ "<leader>wr", function() require("persistence").load() end, desc = "Restore Workspace" },

			-- Select a workspace to load
			{ "<leader>ws", function() require("persistence").select() end, desc = "Select Workspace" },

			-- Restore the last workspace
			{
				"<leader>wl",
				function() require("persistence").load({ last = true }) end,
				desc = "Restore Last Workspace",
			},
		},
	},
	{
		"gbprod/yanky.nvim",
		lazy = false,
		opts = { highlight = { on_yank = false, on_put = false } },
		keys = {
			{
				"<leader>fr",
				function() require("telescope").extensions.yank_history.yank_history() end,
				mode = { "n", "x" },
				desc = "Open Yank History",
			},
		},
	},
	{
		"nvim-mini/mini.pairs",
		version = "*",
		opts = {
			modes = { insert = true, command = true, terminal = false },
		},
	},
	{ "windwp/nvim-ts-autotag", opts = {} },
	{
		"folke/todo-comments.nvim",
		lazy = false,
		dependencies = { "nvim-lua/plenary.nvim" },
		opts = {},
		keys = {
			{ "<leader>tt", "<cmd>TodoTelescope<CR>", desc = "Search TODO comments" },
			{ "<leader>tq", "<cmd>TodoQuickFix<CR>", desc = "TODO comments to quickfix" },
		},
	},
	{ "iamyoki/buffer-reopen.nvim", opts = {} },
	{
		"chrisgrieser/nvim-recorder",
		dependencies = "rcarriga/nvim-notify", -- optional
		opts = {
			slots = { "a", "b" },
			mapping = {
				startStopRecording = "q",
				playMacro = "Q",
				switchSlot = "<leader>ms",
				editMacro = "cq",
				deleteAllMacros = "dq",
				yankMacro = "yq",
				addBreakPoint = "##",
			},
		}, -- required even with default settings, since it calls `setup()`
	},
}
