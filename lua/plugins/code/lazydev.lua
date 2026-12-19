return {
	{
		"folke/lazydev.nvim",
		-- Configures lua_ls for editing this config: lazily adds type stubs
		-- for required plugins (`require` / `---@module`) and extra libraries.
		-- Loads only in Lua buffers; no Lua code imports it directly.
		ft = "lua", -- only load on lua files
		---@module "lazydev"
		---@type lazydev.Config
		opts = {
			library = {
				"blink.lib", -- types for require("blink.lib")
				-- See the configuration section for more details
				-- Load luvit types when the `vim.uv` word is found
				{ path = "${3rd}/luv/library", words = { "vim%.uv" } },
			},
		},
	},
}
