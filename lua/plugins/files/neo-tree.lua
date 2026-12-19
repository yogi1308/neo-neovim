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
    	config = function()
		---@module "neo-tree"
		---@type neotree.Config
		local opts = {
			filesystem = {
				window = {
					mappings = {
						["Z"] = "expand_all_nodes",
					},
				},
			},
		}
		require("neo-tree").setup(opts)
		vim.keymap.set("n", "<leader>nn", function()
			vim.cmd("Neotree filesystem toggle left")
		end, { desc = "Opens Filesystem using Neo-tree to the left" })
	end,
  }
}
