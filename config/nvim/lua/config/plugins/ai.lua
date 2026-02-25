return {
	{
		"yetone/avante.nvim",
		event = "VeryLazy",
		version = false,
		build = "make",
		dependencies = {
			"nvim-treesitter/nvim-treesitter",
			"nvim-lua/plenary.nvim",
			"MunifTanjim/nui.nvim",
			"nvim-telescope/telescope.nvim",
			"zbirenbaum/copilot.lua",
			"Kaiser-Yang/blink-cmp-avante",
			"stevearc/dressing.nvim",
			{
				"MeanderingProgrammer/render-markdown.nvim",
				opts = {
					file_types = { "markdown", "Avante" },
				},
				ft = { "markdown", "Avante" },
			},
		},
		opts = {
			mode = "agentic",
			provider = "copilot",
			providers = {
				copilot = {
					model = "gpt-4.1",
				},
			},
			prompt_logger = {
				enabled = false,
			},
			auto_suggestions_provider = nil,
			behavior = {
				use_cwd_as_project_root = true,
			},
			file_selector = {
				provider = "telescope",
			},
			web_search_engine = {
				provider = "google",
			},
		},
	},
	{
		"zbirenbaum/copilot.lua",
		cmd = "Copilot",
		event = "InsertEnter",
		---@module "copilot"
		opts = {
			suggestion = {
				auto_trigger = true,
			},
			copilot_model = "gpt-41-copilot",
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

			vim.keymap.set("i", "<C-n>", require("copilot.suggestion").next, { desc = "[N]ext Suggestion" })
			vim.keymap.set("i", "<C-p>", require("copilot.suggestion").prev, { desc = "[P]rev Suggestion" })

			vim.keymap.set("i", "<C-a>", require("copilot.suggestion").accept, { desc = "[A]ccept Suggestion" })

			vim.keymap.set(
				"i",
				"<C-e>",
				require("copilot.suggestion").accept_word,
				{ desc = "Accept to [E]nd of Word" }
			)
		end,
	},
}
