return {
	{
		"nvim-neo-tree/neo-tree.nvim",
		branch = "v3.x",
		dependencies = {
			"nvim-lua/plenary.nvim",
			"MunifTanjim/nui.nvim",
			"nvim-tree/nvim-web-devicons", -- optional, but recommended
		},
		lazy = false, -- neo-tree will lazily load itself
		---@module "neo-tree"
		---@type neotree.Config
		opts = {
			filesystem = {
				window = {
					mappings = {
						["Z"] = "expand_all_nodes",
					},
				},
			},
		},
		keys = {
			{
				"<leader>nn",
				"<cmd>Neotree filesystem toggle left<CR>",
				desc = "Opens Filesystem using Neo-tree to the left",
			},
		},
	},
}
