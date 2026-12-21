return {
	"mfussenegger/nvim-dap",
	dependencies = { "nvim-neotest/nvim-nio", "rcarriga/nvim-dap-ui" },

	init = function() -- install adapters via Mason
		require("helpers").install_mason({ "codelldb", "debugpy" })
	end,

	keys = {
		{ "<leader>dt", function() require("dap").toggle_breakpoint() end, desc = "Toggle breakpoint" },
		{ "<leader>dc", function() require("dap").continue() end, desc = "Continue" },
		{ "<leader>do", function() require("dap").step_over() end, desc = "Step over" },
		{ "<leader>di", function() require("dap").step_into() end, desc = "Step into" },
		{ "<leader>dO", function() require("dap").step_out() end, desc = "Step out" },
		{ "<leader>dx", function() require("dap").terminate() end, desc = "Terminate" },
		{ "<leader>du", function() require("dapui").toggle() end, desc = "Toggle DAP UI" },
		{ "<leader>de", function() require("dapui").eval() end, desc = "Evaluate expression" },
	},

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
				program = function() return vim.fn.input("Executable: ", vim.fn.getcwd() .. "/", "file") end,
			},
		}
		dap.configurations.cpp = dap.configurations.c

		dap.adapters.python = { type = "executable", command = bin .. "debugpy-adapter" }
		dap.configurations.python = {
			{ name = "Launch", type = "python", request = "launch", program = "${file}" },
		}
	end,
}
