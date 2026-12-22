local skip_expand = {
	[".git"] = true,
	["node_modules"] = true,
}

-- Recursively expand directories except skipped names
local function expand_all_except_skipped(state)
	local fs = require("neo-tree.sources.filesystem")
	local renderer = require("neo-tree.ui.renderer")

	local function expand(node)
		-- Stop at files and skipped directories
		if node.type ~= "directory" or skip_expand[node.name] then
			return
		end
		local id = node:get_id()
		-- Lazy-load unloaded directories, then continue once loaded
		if not node.loaded then
			fs.toggle_directory(state, node, nil, false, false, function()
				local loaded = state.tree:get_node(id)
				if loaded then
					expand(loaded)
				end
			end)
			return
		end
		-- Expand loaded directory in place
		if node:expand() then
			renderer.redraw(state)
		end
		-- Recurse into visible children
		for _, child in ipairs(state.tree:get_nodes(id)) do
			expand(child)
		end
	end

	-- Start from top-level nodes
	for _, node in ipairs(state.tree:get_nodes()) do
		expand(node)
	end
end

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
						["Z"] = expand_all_except_skipped,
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
