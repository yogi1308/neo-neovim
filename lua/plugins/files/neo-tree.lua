return {
	{
		"nvim-neo-tree/neo-tree.nvim",
		branch = "v3.x",
        lazy = false,
		dependencies = {
			"nvim-lua/plenary.nvim",
			"MunifTanjim/nui.nvim",
			"nvim-tree/nvim-web-devicons", -- optional, but recommended
		},
		---@module "neo-tree"
		---@type neotree.Config
		opts = {
			default_component_configs = {
				indent = {
					indent_size = 4,
				},
			},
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
