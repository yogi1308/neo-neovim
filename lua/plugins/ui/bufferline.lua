local function jump_to(position) require("bufferline").go_to(position, true) end

local function goto_buffer(first)
	local digits = first
	while true do
		local key = vim.fn.getcharstr()
		if key == "b" then
			jump_to(tonumber(digits))
			return
		elseif key == "\27" then
			return
		elseif key:match("^%d$") then
			digits = digits .. key
		else
			vim.api.nvim_feedkeys(key, "ni", false)
			return
		end
	end
end

return {
	"akinsho/bufferline.nvim",
	version = "*",
	dependencies = "nvim-tree/nvim-web-devicons",
	lazy = false,
	opts = {
		options = {
			numbers = "ordinal",
			always_show_bufferline = true,
			custom_filter = function(bufnr)
				local bt = vim.bo[bufnr].buftype
				local ft = vim.bo[bufnr].filetype
				local name = vim.api.nvim_buf_get_name(bufnr)

				return bt == ""
					and name ~= ""
					and vim.fn.isdirectory(name) == 0
					and not name:match("/%[[^/]+%]$")
					and not name:match("/Grug FAR %-")
					and ft ~= "neo-tree"
					and not ft:match("^opencode")
					and ft ~= "smear-cursor"
			end,
			indicator = { style = "underline" },
			offsets = {
				{
					filetype = "neo-tree",
					text = "File Explorer",
				},
			},
			diagnostics = "nvim_lsp",
			diagnostics_indicator = function(count, level)
				local icon = level:match("error") and " " or " "
				return " " .. icon .. count
			end,
		},
	},
	keys = {
		{ "<S-l>", "<cmd>BufferLineCycleNext<CR>", desc = "Next buffer" },
		{ "<S-h>", "<cmd>BufferLineCyclePrev<CR>", desc = "Prev buffer" },
		{ "<A-l>", "<cmd>BufferLineMoveNext<CR>", desc = "Move buffer(tabs) right" },
		{ "<A-h>", "<cmd>BufferLineMovePrev<CR>", desc = "Move buffer(tabs) left" },
		{ "<leader>bd", "<cmd>bdelete!<CR>", desc = "Close current buffer" },
		{ "<leader>bo", "<cmd>BufferLineCloseOthers<CR>", desc = "Close all buffers except the current one" },
		{
			"<leader>0",
			function() jump_to(-1) end,
			desc = "Last buffer",
		},
		{ "<leader>1", function() goto_buffer("1") end, desc = "Go to buffer (end with b)" },
		{ "<leader>2", function() goto_buffer("2") end, desc = "Go to buffer (end with b)" },
		{ "<leader>3", function() goto_buffer("3") end, desc = "Go to buffer (end with b)" },
		{ "<leader>4", function() goto_buffer("4") end, desc = "Go to buffer (end with b)" },
		{ "<leader>5", function() goto_buffer("5") end, desc = "Go to buffer (end with b)" },
		{ "<leader>6", function() goto_buffer("6") end, desc = "Go to buffer (end with b)" },
		{ "<leader>7", function() goto_buffer("7") end, desc = "Go to buffer (end with b)" },
		{ "<leader>8", function() goto_buffer("8") end, desc = "Go to buffer (end with b)" },
		{ "<leader>9", function() goto_buffer("9") end, desc = "Go to buffer (end with b)" },
		{ "<leader>bp", "<cmd>BufferLineTogglePin<CR>", desc = "Toggle buffer pin" },
	},
}
