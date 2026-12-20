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
} -- TODO: p5.js plugin, 
-- TODO: also consider diffview.nvim
