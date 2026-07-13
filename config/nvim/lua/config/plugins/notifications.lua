return {
	{
		"folke/noice.nvim",
		event = "VeryLazy",
		keys = {
			{ "<leader>n", "<cmd>Noice history<CR>", desc = "[N]otification history" },
		},
		dependencies = {
			"rcarriga/nvim-notify",
		},
		opts = {
			notify = {
				enabled = true,
				view = "notify",
			},
			lsp = {
				hover = { enabled = true },
				signature = { enabled = true },
				progress = {
					enabled = false,
				},
				override = {
					["vim.lsp.util.convert_input_to_markdown_lines"] = true,
					["vim.lsp.util.stylize_markdown"] = true,
				},
			},
			presets = {
				bottom_search = true,
				lsp_doc_border = true,
			},
			routes = {
				{
					filter = {
						event = "msg_show",
						kind = "",
						find = "change; before #",
					},
					opts = { skip = true },
				},
			},
		},
	},
	{
		"rcarriga/nvim-notify",
		opts = {
			stages = "fade_in_slide_out",
			timeout = 2500,
			render = "wrapped-compact",
		},
		config = function(_, opts)
			local notify = require("notify")
			notify.setup(opts)
			vim.notify = notify
		end,
	},
}
