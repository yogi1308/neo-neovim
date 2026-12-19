return {
	"mfussenegger/nvim-dap",
	dependencies = { "nvim-neotest/nvim-nio", "rcarriga/nvim-dap-ui" },

	init = function() -- install debug adapters via Mason
		for _, name in ipairs({ "codelldb", "debugpy" }) do
			local pkg = require("mason-registry").get_package(name)
			if not pkg:is_installed() and not pkg:is_installing() then pkg:install() end
		end
	end,

	config = function() -- configure UI, adapters and keymaps
		local dap, dapui = require("dap"), require("dapui")
		local bin = vim.fn.stdpath("data") .. "/mason/bin/"
		dapui.setup()

		dap.adapters.codelldb = {
			type = "server",
			port = "${port}",
			executable = { command = bin .. "codelldb", args = { "--port", "${port}" } },
		}
		dap.configurations.c = {
			{
				name = "Launch",
				type = "codelldb",
				request = "launch",
				program = function() return vim.fn.input("Executable: ", vim.fn.getcwd() .. "/", "file") end,
				cwd = "${workspaceFolder}",
			},
		}
		dap.configurations.cpp = dap.configurations.c

		dap.adapters.python = { type = "executable", command = bin .. "debugpy-adapter" }
		dap.configurations.python = {
			{ name = "Launch", type = "python", request = "launch", program = "${file}", cwd = "${workspaceFolder}" },
		}

		for _, event in ipairs({ "launch", "attach" }) do
			dap.listeners.before[event].dapui_config = function() dapui.open() end
		end
		for _, event in ipairs({ "event_terminated", "event_exited" }) do
			dap.listeners.before[event].dapui_config = function() dapui.close() end
		end

		local map = function(lhs, rhs, desc) vim.keymap.set("n", "<leader>" .. lhs, rhs, { desc = "DAP " .. desc }) end
		map("dt", dap.toggle_breakpoint, "toggle breakpoint")
		map("dc", dap.continue, "continue")
		map("do", dap.step_over, "step over")
		map("di", dap.step_into, "step into")
		map("dO", dap.step_out, "step out")
		map("dx", dap.terminate, "terminate")
		map("du", dapui.toggle, "toggle UI")
		map("de", dapui.eval, "eval expression")
	end,
}
