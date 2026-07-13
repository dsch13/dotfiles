return {
	{
		"zbirenbaum/copilot.lua",
		cmd = "Copilot",
		event = "InsertEnter",
		---@module "copilot"
		opts = {
			suggestion = {
				auto_trigger = true,
				keymap = {
					accept = "<C-a>",
					accept_word = "<C-e>",
					next = "<C-n>",
					prev = "<C-p>",
				},
			},
			logger = {
				file = vim.fn.stdpath("log") .. "/copilot-lua.log",
				file_log_level = vim.log.levels.WARN,
				print_log_level = vim.log.levels.WARN,
				trace_lsp = "off",
				trace_lsp_progress = false,
				log_lsp_messages = false,
			},
		},
		init = function()
			vim.api.nvim_create_autocmd("User", {
				pattern = "BlinkCmpMenuOpen",
				callback = function()
					vim.b.copilot_suggestion_hidden = true
				end,
			})

			vim.api.nvim_create_autocmd("User", {
				pattern = "BlinkCmpMenuClose",
				callback = function()
					vim.b.copilot_suggestion_hidden = false
				end,
			})

			vim.keymap.set("n", "<leader>ct", function()
				require("copilot.suggestion").toggle_auto_trigger()
				vim.notify(
					"Copilot Completion: " .. (vim.b.copilot_suggestion_auto_trigger and "Enabled" or "Disabled")
				)
			end, { desc = "[C]opilot [T]oggle" })
		end,
	},
}
