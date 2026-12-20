return {
	{
		"nvim-telescope/telescope.nvim",
		version = "*",
		dependencies = {
			"nvim-lua/plenary.nvim",
			-- optional but recommended
			{ "nvim-telescope/telescope-fzf-native.nvim", build = "make" },
		},
		config = function()
			local telescope = require("telescope")
			local builtin = require("telescope.builtin")

			-- Trouble integration
			local open_with_trouble = require("trouble.sources.telescope").open

			-- Use this to add more results without clearing the trouble list
			local add_to_trouble = require("trouble.sources.telescope").add

			telescope.setup({
				defaults = {
					mappings = {
						i = { ["<A-t>"] = open_with_trouble },
						n = { ["<A-t>"] = open_with_trouble },
					},
				},
			})

			telescope.load_extension("notify")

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

			vim.keymap.set("n", "<leader>ff", builtin.find_files, { desc = "Telescope find files" })
			vim.keymap.set("n", "<leader>fg", builtin.live_grep, { desc = "Telescope live grep" })
			vim.keymap.set("n", "<leader>fh", builtin.help_tags, { desc = "Telescope help tags" })
			vim.keymap.set("n", "<leader>fk", "<cmd>Telescope keymaps<CR>", { desc = "Telescope Find keymaps" })
			vim.keymap.set("n", "<leader>fo", "<cmd>Telescope oldfiles<CR>", { desc = "Telescope open recent files" })
			vim.keymap.set("n", "<leader>fR", "<cmd>Telescope registers<CR>", { desc = "Telescope open registers" })
			vim.keymap.set("n", "<leader>fn", "<cmd>Telescope notify<CR>", { desc = "Telescope notification history" })

			vim.keymap.set("n", "<leader>fa", function()
				builtin.find_files({ hidden = true, no_ignore = true })
			end, { desc = "Telescope find all files (hidden)" })

			vim.keymap.set("n", "<leader>fw", builtin.grep_string, { desc = "Telescope grep word under cursor" })
			vim.keymap.set("n", "<leader>fd", builtin.diagnostics, { desc = "Telescope diagnostics" })
			vim.keymap.set("n", "<leader>f:", builtin.command_history, { desc = "Telescope command history" })
			vim.keymap.set("n", "<leader>fm", builtin.man_pages, { desc = "Telescope man pages" })

			vim.keymap.set("n", "<leader>fp", builtin.builtin, { desc = "Telescope pick a picker" })

			-- 2. Live Grep (including hidden)
			-- We use 'additional_args' to pass the flag to the underlying 'ripgrep' command
			vim.keymap.set("n", "<leader>fG", function()
				builtin.live_grep({ additional_args = { "--hidden", "--no-ignore" } })
			end, { desc = "Telescope live grep (including hidden)" })

			vim.keymap.set("n", "<leader>ft", function()
				builtin.colorscheme({ enable_preview = true })
			end, { desc = "Telescope themes" })
		end,
	},
	{
		"nvim-telescope/telescope-ui-select.nvim",
		config = function()
			require("telescope").setup({
				extensions = {
					["ui-select"] = { require("telescope.themes").get_dropdown({}) },
				},
			})
			require("telescope").load_extension("ui-select")
		end,
	},
}
