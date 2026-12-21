return {
	"goolord/alpha-nvim",
	event = "VimEnter",
	keys = {
		{ "<leader>al", "<cmd>Alpha<CR>", desc = "Open Alpha Dashboard" },
	},
	config = function()
		local alpha = require("alpha")
		local dashboard = require("alpha.themes.dashboard")
		local fortune = require("alpha.fortune")

		dashboard.section.header.val = {
			"                                                     ",
			"  ███╗   ██╗███████╗ ██████╗ ██╗   ██╗██╗███╗   ███╗ ",
			"  ████╗  ██║██╔════╝██╔═══██╗██║   ██║██║████╗ ████║ ",
			"  ██╔██╗ ██║█████╗  ██║   ██║██║   ██║██║██╔████╔██║ ",
			"  ██║╚██╗██║██╔══╝  ██║   ██║╚██╗ ██╔╝██║██║╚██╔╝██║ ",
			"  ██║ ╚████║███████╗╚██████╔╝ ╚████╔╝ ██║██║ ╚═╝ ██║ ",
			"  ╚═╝  ╚═══╝╚══════╝ ╚═════╝   ╚═══╝  ╚═╝╚═╝     ╚═╝ ",
			"                                                     ",
		}
		vim.api.nvim_set_hl(0, "AlphaHeader", { fg = "#FE9492" })
		dashboard.section.header.opts.hl = "AlphaHeader"

		dashboard.section.buttons.val = {
			dashboard.button("f", "  > Find file", "<cmd>Telescope find_files hidden=true<CR>"),
			dashboard.button("e", "  > New file", "<cmd>ene <BAR> startinsert <CR>"),
			dashboard.button("r", "  > Recent", "<cmd>Telescope oldfiles<CR>"),
			dashboard.button("g", "  > Find Text", "<cmd>Telescope live_grep<CR>"),
			dashboard.button(
				"p",
				"  > Projects",
				"<cmd>lua require('telescope.builtin').find_files({ cwd = vim.fn.expand('~/projects'), hidden = true })<CR>"
			),
			dashboard.button("c", "  > Config", ":e $MYVIMRC | cd ~/.dotfiles/nvim/.config/nvim<CR>"),
			dashboard.button("l", "  > Lazy", "<cmd>Lazy<CR>"),
			dashboard.button("w", "  > Restore Workspace", "<cmd>lua require('persistence').load()<CR>"),
			dashboard.button("s", "  > Select Workspace", "<cmd>lua require('persistence').select()<CR>"),
			dashboard.button(
				"W",
				"  > Restore Last Workspace",
				"<cmd>lua require('persistence').load({ last = true })<CR>"
			),
			dashboard.button("q", "  > Quit NVIM", "<cmd>qa<CR>"),
		}

		alpha.setup(dashboard.opts)

		dashboard.section.footer.val = fortune()

		vim.api.nvim_create_autocmd("FileType", {
			pattern = "alpha",
			command = "setlocal nofoldenable",
		})
	end,
}
