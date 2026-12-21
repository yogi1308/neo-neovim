return {
	{
		"sudo-tee/opencode.nvim",
		dependencies = {
			{
				"MeanderingProgrammer/render-markdown.nvim",
				opts = {
					anti_conceal = { enabled = false },
					file_types = { "markdown", "opencode_output" },
				},
				ft = { "markdown", "opencode_output" },
			},
		},
		opts = {},
		init = function()
			-- render-markdown only conceals when conceallevel > 0; the output
			-- window inherits the global 0, so markdown showed raw.
			vim.api.nvim_create_autocmd({ "FileType", "WinEnter" }, {
				callback = function()
					if vim.bo.filetype == "opencode_output" then
						vim.wo.conceallevel = 2
						vim.wo.concealcursor = "nc"
					end
				end,
			})
		end,
	},
}
