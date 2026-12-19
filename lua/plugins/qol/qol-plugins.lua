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
			{
				"<leader>wr",
				function()
					require("persistence").load()
				end,
				desc = "Restore Workspace",
			},

			-- Select a workspace to load
			{
				"<leader>ws",
				function()
					require("persistence").select()
				end,
				desc = "Select Workspace",
			},

			-- Restore the last workspace
			{
				"<leader>wl",
				function()
					require("persistence").load({ last = true })
				end,
				desc = "Restore Last Workspace",
			},
		},
	},
	{
		"gbprod/yanky.nvim",
		opts = {},
		keys = {
			{
				"<leader>fr",
				function()
					require("telescope").extensions.yank_history.yank_history()
				end,
				mode = { "n", "x" },
				desc = "Open Yank History",
			},
		},
	},
	{
		"nvim-mini/mini.pairs",
		version = "*",
		config = function()
			require("mini.pairs").setup({
				modes = { insert = true, command = true, terminal = false },
			})
		end,
	},
	{ "windwp/nvim-ts-autotag", opts = {} },
	{
		"sudo-tee/opencode.nvim",
		dependencies = {
			{
				"MeanderingProgrammer/render-markdown.nvim",
				opts = {
					anti_conceal = { enabled = false },
					file_types = { "markdown", "opencode_output" },
				},
				ft = { "markdown", "opencode_output" },
			},
		},
		opts = {},
		config = function(_, opts)
			require("opencode").setup(opts)
			-- render-markdown only conceals when conceallevel > 0; the output
			-- window inherits the global 0, so markdown showed raw.
			vim.api.nvim_create_autocmd({ "FileType", "WinEnter" }, {
				callback = function()
					if vim.bo.filetype == "opencode_output" then
						vim.wo.conceallevel = 2
						vim.wo.concealcursor = "nc"
					end
				end,
			})
		end,
	},
	{
		"folke/todo-comments.nvim",
		dependencies = { "nvim-lua/plenary.nvim" },
		opts = {},
		keys = {
			{ "<leader>tt", "<cmd>TodoTelescope<CR>", desc = "Search TODO comments" },
			{ "<leader>tq", "<cmd>TodoQuickFix<CR>", desc = "TODO comments to quickfix" },
			{ "<leader>tl", "<cmd>TodoLocList<CR>", desc = "TODO comments to location list" },
		},
	},
}
