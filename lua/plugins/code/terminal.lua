return {
	"akinsho/toggleterm.nvim",
	version = "*",
	opts = {
		open_mapping = "<C-\\>",
		direction = "horizontal",
		size = math.floor(vim.o.lines * 0.4),
	},
	config = function(_, opts)
		require("toggleterm").setup(opts)

		vim.keymap.set("t", "<Esc>", "<C-\\><C-n>", { desc = "Exit terminal mode" })

		local Terminal = require("toggleterm.terminal").Terminal

		local function run(cmd)
			Terminal:new({ cmd = cmd, direction = "horizontal", close_on_exit = false }):toggle()
		end

		local function compiler_for(file)
			return file:match("%.c$") and "gcc" or "g++"
		end

		local function sh(s)
			return vim.fn.shellescape(s)
		end

		-- Uses the nearest .venv's python (searching upward), else system python.
		local function python_cmd()
			local venv = vim.fn.findfile(".venv/bin/python", vim.fn.expand("%:p:h") .. ";")
			local py = venv ~= "" and vim.fn.fnamemodify(venv, ":p") or "python"
			return sh(py) .. " " .. sh(vim.fn.expand("%:p"))
		end

		vim.keymap.set("n", "<leader>pr", function()
			run(python_cmd())
		end, { desc = "Run Python file" })

		vim.keymap.set("n", "<leader>cb", function()
			local file, out = vim.fn.expand("%:p"), vim.fn.expand("%:p:r")
			run(compiler_for(file) .. " -g -o " .. sh(out) .. " " .. sh(file))
		end, { desc = "Build C/C++ file" })

		vim.keymap.set("n", "<leader>cr", function()
			run(sh(vim.fn.expand("%:p:r")))
		end, { desc = "Run C/C++ executable" })

		vim.keymap.set("n", "<leader>cx", function()
			local file, out = vim.fn.expand("%:p"), vim.fn.expand("%:p:r")
			run(compiler_for(file) .. " -g -o " .. sh(out) .. " " .. sh(file) .. " && " .. sh(out))
		end, { desc = "Build and run C/C++" })
	end,
}
