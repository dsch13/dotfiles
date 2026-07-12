return {
	-- {
	-- 	"yetone/avante.nvim",
	-- 	event = "VeryLazy",
	-- 	version = false,
	-- 	build = "make",
	-- 	dependencies = {
	-- 		"nvim-treesitter/nvim-treesitter",
	-- 		"nvim-lua/plenary.nvim",
	-- 		"MunifTanjim/nui.nvim",
	-- 		"nvim-telescope/telescope.nvim",
	-- 		"zbirenbaum/copilot.lua",
	-- 		"Kaiser-Yang/blink-cmp-avante",
	-- 		"stevearc/dressing.nvim",
	-- 		{
	-- 			"MeanderingProgrammer/render-markdown.nvim",
	-- 			opts = {
	-- 				file_types = { "markdown", "Avante" },
	-- 			},
	-- 			ft = { "markdown", "Avante" },
	-- 		},
	-- 	},
	-- 	opts = {
	-- 		mode = "agentic",
	-- 		provider = "copilot",
	-- 		providers = {
	-- 			copilot = {
	-- 				model = "gpt-4.1",
	-- 			},
	-- 		},
	-- 		prompt_logger = {
	-- 			enabled = false,
	-- 		},
	-- 		auto_suggestions_provider = nil,
	-- 		behavior = {
	-- 			use_cwd_as_project_root = true,
	-- 		},
	-- 		file_selector = {
	-- 			provider = "telescope",
	-- 		},
	-- 		web_search_engine = {
	-- 			provider = "google",
	-- 		},
	-- 	},
	-- },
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
				file_log_level = vim.log.levels.DEBUG,
				print_log_level = vim.log.levels.WARN,
				trace_lsp = "verbose",
				trace_lsp_progress = true,
				log_lsp_messages = true,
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
