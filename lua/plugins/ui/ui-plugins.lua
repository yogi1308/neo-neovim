return {
	{
		"nvim-lualine/lualine.nvim",
		dependencies = { "nvim-tree/nvim-web-devicons" },
		opts = {
			sections = {
				lualine_x = {
					"searchcount",
					"encoding",
					"fileformat",
					"filetype",
					"lsp_status",
				},
			},
		},
	},
	{
		"rcarriga/nvim-notify",
		lazy = false,
		---@module "notify"
		---@type notify.Config
		opts = { render = "compact", animate = "fade_in_slide_out", merge_duplicates = true},
		config = function(_, opts)
			require("notify").setup(opts)
			vim.notify = require("notify")

			vim.keymap.set("n", "<Esc>", function()
				require("notify").dismiss({ silent = true, pending = true })
			end, { desc = "Dismiss notifications" })
		end,
	},
	{
		"sphamba/smear-cursor.nvim",
		---@module "smear_cursor"
		---@type SmearCursor.Config
		opts = {},
	},
	{
		"karb94/neoscroll.nvim",
		opts = {},
	},
	{
		"rachartier/tiny-cmdline.nvim",
		config = function()
			vim.o.cmdheight = 0
			require("tiny-cmdline").setup({
				native_types = {},
				menu_col_offset = 1,
				title = {
					enabled = true,
				},
			})
		end,
	},
}
