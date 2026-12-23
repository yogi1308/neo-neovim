local instance_name = "main"

local function search_with_grug()
	local grug = require("grug-far")
	local selection = grug.get_current_visual_selection(true)
	local search = selection or vim.fn.expand("<cword>")

	local instance = grug.has_instance(instance_name) and grug.get_instance(instance_name)
	if instance then
		instance:update_input_values({ search = search }, false)
		instance:search()
		instance:open()
	elseif selection then
		grug.with_visual_selection({ instanceName = instance_name })
	else
		grug.open({ instanceName = instance_name, prefills = { search = search } })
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
				search_with_grug,
				mode = { "n", "x" },
				desc = "Search and replace",
			},
		},
	},
}
