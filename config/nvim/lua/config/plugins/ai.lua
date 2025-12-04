return {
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
		mode = "legacy",
		provider = "copilot",
		providers = {
			copilot = {
				model = "claude-sonnet-4", -- Excellent for complex reasoning and planning
			},
		},
		prompt_logger = {
			enabled = false,
		},
		-- Disable auto_suggestions in Avante to rely on copilot.lua for inline completions
		-- This avoids duplication and cost optimization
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
}
