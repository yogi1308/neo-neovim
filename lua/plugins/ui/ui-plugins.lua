return {
	{
		"nvim-lualine/lualine.nvim",
		dependencies = {
			"nvim-tree/nvim-web-devicons",
			"folke/trouble.nvim",
		},
		opts = function()
			local symbols = require("trouble").statusline({
				mode = "lsp_document_symbols",
				groups = {},
				title = false,
				filter = { range = true },
				format = "{kind_icon}{symbol.name:Normal}",
				hl_group = "lualine_c_normal",
			})

			return {
				sections = {
					lualine_c = {
						{
							symbols.get,
							cond = symbols.has,
						},
					},
					lualine_x = {
						{
							function()
								local reg = vim.fn.reg_recording()
								return reg ~= "" and "recording @" .. reg or ""
							end,
							color = { fg = "#ff9e64" },
						},

						"searchcount",
						"encoding",
						"fileformat",
						"filetype",
						"lsp_status",
					},
				},
			}
		end,
	},

	{
		"rcarriga/nvim-notify",  -- TODO: better notification integration
		lazy = false,
		---@module "notify"
		---@type notify.Config
		opts = { render = "compact", animate = "fade_in_slide_out", merge_duplicates = true },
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
