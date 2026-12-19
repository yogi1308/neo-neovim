return {
	"mfussenegger/nvim-dap",
	dependencies = { "nvim-neotest/nvim-nio", "rcarriga/nvim-dap-ui" },

	init = function() -- install adapters via Mason
		require("helpers").install_mason({ "codelldb", "debugpy" })
	end,

	config = function()
		local dap, dapui = require("dap"), require("dapui")
		local bin = vim.fn.stdpath("data") .. "/mason/bin/"
		dapui.setup()
		dap.listeners.before.launch.dapui_config = dapui.open
		dap.listeners.before.attach.dapui_config = dapui.open
		dap.listeners.before.event_terminated.dapui_config = dapui.close
		dap.listeners.before.event_exited.dapui_config = dapui.close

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
				program = function()
					return vim.fn.input("Executable: ", vim.fn.getcwd() .. "/", "file")
				end,
			},
		}
		dap.configurations.cpp = dap.configurations.c

		dap.adapters.python = { type = "executable", command = bin .. "debugpy-adapter" }
		dap.configurations.python = {
			{ name = "Launch", type = "python", request = "launch", program = "${file}" },
		}

		vim.keymap.set("n", "<leader>dt", dap.toggle_breakpoint)
		vim.keymap.set("n", "<leader>dc", dap.continue)
		vim.keymap.set("n", "<leader>do", dap.step_over)
		vim.keymap.set("n", "<leader>di", dap.step_into)
		vim.keymap.set("n", "<leader>dO", dap.step_out)
		vim.keymap.set("n", "<leader>dx", dap.terminate)
		vim.keymap.set("n", "<leader>du", dapui.toggle)
		vim.keymap.set("n", "<leader>de", dapui.eval)
	end,
}
