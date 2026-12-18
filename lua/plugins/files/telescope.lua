return {
    'nvim-telescope/telescope.nvim', version = '*',
    dependencies = {
        'nvim-lua/plenary.nvim',
        -- optional but recommended
        { 'nvim-telescope/telescope-fzf-native.nvim', build = 'make' },
    },
    	config = function()
		local builtin = require("telescope.builtin")
		vim.keymap.set("n", "<leader>ff", builtin.find_files, { desc = "Telescope find files" })
		vim.keymap.set("n", "<leader>fg", builtin.live_grep, { desc = "Telescope live grep" })
		vim.keymap.set("n", "<leader>fh", builtin.help_tags, { desc = "Telescope help tags" })
		vim.keymap.set("n", "<leader>fk", ":Telescope keymaps<CR>", { desc = "Telescope Find keymaps" })
		vim.keymap.set("n", "<leader>fo", ":Telescope oldfiles<CR>", { desc = "Telescope open recent files" })
		vim.keymap.set("n", "<leader>fa", function()
			builtin.find_files({ hidden = true, no_ignore = true })
		end, { desc = "Telescope find all files (hidden)" })

		vim.keymap.set("n", "<leader>fw", builtin.grep_string, { desc = "Telescope grep word under cursor" })
		vim.keymap.set("n", "<leader>fr", builtin.resume, { desc = "Telescope resume last picker" })
		vim.keymap.set("n", "<leader>fd", builtin.diagnostics, { desc = "Telescope diagnostics" })
		vim.keymap.set("n", "<leader>fR", builtin.lsp_references, { desc = "Telescope LSP references" })
		vim.keymap.set("n", "<leader>fq", builtin.quickfix, { desc = "Telescope quickfix list" })
		vim.keymap.set("n", "<leader>f:", builtin.command_history, { desc = "Telescope command history" })
		vim.keymap.set("n", "<leader>fc", builtin.colorscheme, { desc = "Telescope colorschemes" })
		vim.keymap.set("n", "<leader>fm", builtin.man_pages, { desc = "Telescope man pages" })
		vim.keymap.set("n", "<leader>gg", builtin.git_status, { desc = "Telescope git status" })
		vim.keymap.set("n", "<leader>gc", builtin.git_commits, { desc = "Telescope git commits" })
		vim.keymap.set("n", "<leader>gb", builtin.git_branches, { desc = "Telescope git branches" })
		vim.keymap.set("n", "<leader>gB", builtin.git_bcommits, { desc = "Telescope git buffer commits" })
		vim.keymap.set("n", "<leader>fp", builtin.builtin, { desc = "Telescope git buffer commits" })

		-- 2. Live Grep (including hidden)
		-- We use 'additional_args' to pass the flag to the underlying 'ripgrep' command
		vim.keymap.set("n", "<leader>fG", function()
			builtin.live_grep({
				additional_args = function(args)
					return { "--hidden", "--no-ignore" }
				end,
			})
		end, { desc = "Telescope live grep (including hidden)" })
	end,

}
