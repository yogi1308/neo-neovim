local function run(cmd)
	local Terminal = require("toggleterm.terminal").Terminal
	Terminal:new({ cmd = cmd, direction = "horizontal", close_on_exit = false }):toggle()
end

local function compiler_for(file) return file:match("%.c$") and "gcc" or "g++" end

local function sh(s) return vim.fn.shellescape(s) end

-- Uses the nearest .venv's python (searching upward), else system python.
local function python_cmd()
	local venv = vim.fn.findfile(".venv/bin/python", vim.fn.expand("%:p:h") .. ";")
	---@cast venv string
	local py = venv ~= "" and vim.fn.fnamemodify(venv, ":p") or "python"
	return sh(py) .. " " .. sh(vim.fn.expand("%:p"))
end

-- Nearest Makefile folder (searching upward), or nil.
local function make_dir()
	local mk = vim.fn.findfile("Makefile", vim.fn.expand("%:p:h") .. ";")
	---@cast mk string
	return mk ~= "" and vim.fn.fnamemodify(mk, ":p:h") or nil
end

-- Build command: `make` if a Makefile exists, else compile the single file.
local function build_cmd()
	local dir = make_dir()
	if dir then return "make -C " .. sh(dir) end
	local file, out = vim.fn.expand("%:p"), vim.fn.expand("%:p:r")
	return compiler_for(file) .. " -g -o " .. sh(out) .. " " .. sh(file)
end

return {
	"akinsho/toggleterm.nvim",
	version = "*",
	lazy = false,
	opts = {
		open_mapping = "<C-\\>",
		direction = "horizontal",
		size = math.floor(vim.o.lines * 0.4),
	},
	keys = {
		{ "<Esc>", "<C-\\><C-n>", mode = "t", desc = "Exit terminal mode" },
		{ "<leader>pr", function() run(python_cmd()) end, desc = "Run Python file" },
		{ "<leader>cb", function() run(build_cmd()) end, desc = "Build C/C++ (Makefile or single file)" },
		{
			"<leader>cr",
			function()
				local dir = make_dir()
				run(dir and ("make -C " .. sh(dir) .. " run") or sh(vim.fn.expand("%:p:r")))
			end,
			desc = "Run C/C++ (make run or executable)",
		},
		{
			"<leader>cx",
			function()
				local dir = make_dir()
				if dir then
					run("make -C " .. sh(dir) .. " && make -C " .. sh(dir) .. " run")
				else
					run(build_cmd() .. " && " .. sh(vim.fn.expand("%:p:r")))
				end
			end,
			desc = "Build and run C/C++",
		},
	},
}
