return {
	{
		"nvim-telescope/telescope.nvim",
		version = "*",
		lazy = false,
		dependencies = {
			"nvim-lua/plenary.nvim",
			{ "nvim-telescope/telescope-ui-select.nvim", lazy = false },
			-- optional but recommended
			{ "nvim-telescope/telescope-fzf-native.nvim", build = "make" },
			{ "nvim-telescope/telescope-file-browser.nvim", lazy = false },
		},
		keys = {
			{ "<leader>ff", function() require("telescope.builtin").find_files() end, desc = "Telescope find files" },
			{ "<leader>fg", function() require("telescope.builtin").live_grep() end, desc = "Telescope live grep" },
			{ "<leader>fh", function() require("telescope.builtin").help_tags() end, desc = "Telescope help tags" },
			{ "<leader>fk", "<cmd>Telescope keymaps<CR>", desc = "Telescope Find keymaps" },
			{ "<leader>fb", "<cmd>Telescope file_browser<CR>", desc = "Telescope file browser" },
			{ "<leader>fo", "<cmd>Telescope oldfiles<CR>", desc = "Telescope open recent files" },
			{ "<leader>fR", "<cmd>Telescope registers<CR>", desc = "Telescope open registers" },
			{ "<leader>fn", "<cmd>Telescope notify<CR>", desc = "Telescope notification history" },
			{
				"<leader>fa",
				function() require("telescope.builtin").find_files({ hidden = true, no_ignore = true }) end,
				desc = "Telescope find all files (hidden)",
			},
			{
				"<leader>fw",
				function() require("telescope.builtin").grep_string() end,
				desc = "Telescope grep word under cursor",
			},
			{ "<leader>fd", function() require("telescope.builtin").diagnostics() end, desc = "Telescope diagnostics" },
			{
				"<leader>f:",
				function() require("telescope.builtin").command_history() end,
				desc = "Telescope command history",
			},
			{ "<leader>fm", function() require("telescope.builtin").man_pages() end, desc = "Telescope man pages" },
			{ "<leader>fp", function() require("telescope.builtin").builtin() end, desc = "Telescope pick a picker" },
			-- 2. Live Grep (including hidden)
			-- We use 'additional_args' to pass the flag to the underlying 'ripgrep' command
			{
				"<leader>fG",
				function() require("telescope.builtin").live_grep({ additional_args = { "--hidden", "--no-ignore" } }) end,
				desc = "Telescope live grep (including hidden)",
			},
			{
				"<leader>ft",
				function()
					vim.opt.rtp:remove("/home/yogi/.local/share/nvim/lazy/base16-nvim")
					require("telescope.builtin").colorscheme({ enable_preview = true })
				end,
				desc = "Telescope themes",
			},
		},
		config = function()
			local telescope = require("telescope")

			-- Trouble integration
			local open_with_trouble = require("trouble.sources.telescope").open

			telescope.setup({
				defaults = {
					layout_config = {
						horizontal = { preview_width = 0.6 },
						vertical = { preview_height = 0.6 },
					},
					mappings = {
						i = { ["<A-t>"] = open_with_trouble },
						n = { ["<A-t>"] = open_with_trouble },
					},
				},
				extensions = {
					["ui-select"] = {
						require("telescope.themes").get_dropdown({}),
					},
				},
			})

			telescope.load_extension("notify")
			telescope.load_extension("ui-select")
			telescope.load_extension("file_browser")

			-- Show line numbers in Telescope preview
			vim.api.nvim_create_autocmd("User", {
				pattern = "TelescopePreviewerLoaded",
				callback = function(args)
					if args.data.filetype ~= "help" then
						vim.wo.number = true
						vim.wo.relativenumber = false
					end
				end,
			})
		end,
	},
}
