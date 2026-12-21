local instance_name = "main"

local function search_visual_selection()
	local grug = require("grug-far")
	local selection = grug.get_current_visual_selection(true)
	if not selection then return end

	local instance = grug.has_instance(instance_name) and grug.get_instance(instance_name)
	if instance then
		instance:update_input_values({ search = selection }, false)
		instance:search()
		instance:open()
	else
		grug.with_visual_selection({ instanceName = instance_name })
	end
end

return {
	{
		"MagicDuck/grug-far.nvim",
		opts = {
			windowCreationCommand = "vsplit | setlocal winwidth=1 | execute 'vertical resize ' . float2nr(&columns * 0.2)",
		},
		keys = {
			{
				"<leader>sr",
				function() require("grug-far").toggle_instance({ instanceName = instance_name }) end,
				desc = "Toggle search and replace",
			},
			{ "<leader>sw", search_visual_selection, mode = "x", desc = "Search selected text" },
		},
	},
}
