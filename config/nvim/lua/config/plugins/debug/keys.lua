local M = {}

M.setup = function(dap, dapui)
	-- BASIC DEBUG CONTROL
	vim.keymap.set("n", "<F5>", dap.continue, { desc = "Start/Continue Debugging" })

	vim.keymap.set("n", "<F10>", dap.step_over, { desc = "Step Over" })

	vim.keymap.set("n", "<F11>", dap.step_into, { desc = "Step Into" })

	vim.keymap.set("n", "<F12>", dap.step_out, { desc = "Step Out" })

	vim.keymap.set("n", "<Leader>b", dap.toggle_breakpoint, { desc = "Debug [B]reakpoint" })
	vim.keymap.set("n", "<Leader>dB", function()
		dap.set_breakpoint(vim.fn.input("Breakpoint condition: "))
	end, { desc = "[D]ebug [B]reakpoint (conditional)" })

	vim.keymap.set("n", "<leader>dc", dap.run_to_cursor, { desc = "[D]ebug run to [C]ursor" })

	vim.keymap.set("n", "<Leader>dl", function()
		dap.set_breakpoint(nil, nil, vim.fn.input("Log point message: "))
	end, { desc = "[D]ebug [L]ogpoint" })

	vim.keymap.set("n", "<leader>du", function()
		dapui.toggle({ layout = 1 })
	end, { desc = "[D]ebug [U]i" })

	vim.keymap.set("n", "<leader>dR", function()
		dapui.toggle({ layout = 2 })
	end, { desc = "[D]ebug [R]epl" })

	vim.keymap.set("n", "<leader>dT", function()
		dapui.toggle({ layout = 3 })
	end, { desc = "[D]ebug [T]hreads" })

	vim.keymap.set("n", "<leader>dC", function()
		dapui.toggle({ layout = 4 })
	end, { desc = "[D]ebug [C]onsole" })

	vim.keymap.set("n", "<leader>de", function()
		dapui.eval(nil, { enter = true })
	end, { desc = "[D]ebug [E]valuate" })

	vim.keymap.set("n", "<leader>dd", function()
		dap.terminate()
	end, { desc = "[D]ebug [D]etach" })

	vim.keymap.set("n", "<leader>dx", function()
		dap.terminate()
	end, { desc = "[D]ebug E[x]it/terminate" })

	vim.keymap.set("n", "<leader>dn", function()
		require("osv").launch({ port = 8086 })
	end, { desc = "[D]ebug [N]eovim" })

	vim.keymap.set("n", "<leader>dk", function()
		vim.notify(
			[[
                🛠 Debugging Keymaps

                F5   - Continue / Start
                F10  - Step Over
                F11  - Step Into
                F12  - Step Out

                <leader>db - Breakpoint toggle
                <leader>dB - Conditional breakpoint
                <leader>dl - Logpoint

                <leader>du - UI toggle (left)
                <leader>dr - REPL toggle
                <leader>dT - Threads toggle
                <leader>dc - Console toggle
                <leader>de - Evaluate

                <leader>dt - Run to cursor
                <leader>dL - Run last
                <leader>dd - Detach
                <leader>dx - Terminate

                <leader>dn - Debug Neovim (OSV)
            ]],
			vim.log.levels.INFO,
			{ title = "Debug Keymaps" }
		)
	end, { desc = "[D]ebug [K]eymaps" })
end

return M
