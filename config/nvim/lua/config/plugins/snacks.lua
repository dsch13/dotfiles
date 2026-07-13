return {
	"folke/snacks.nvim",
	priority = 1000,
	lazy = false,
	opts = {
		bigfile = { enabled = true },
		dashboard = require("config.plugins.snacks.dashboard").dashboard,
		indent = { enabled = true },
		input = { enabled = true },
		notifier = { enabled = false },
		quickfile = { enabled = true },
		words = { enabled = true },
		---@class snacks.scroll.Config
		scroll = {
			enabled = true,
			animate = {
				duration = { step = 45, total = 100 },
			},
		},
	},
	keys = {
		{
			"<leader>x",
			function()
				require("snacks").bufdelete()
			end,
			desc = "Close Buffer",
		},
	},
	init = function()
		vim.api.nvim_create_autocmd("User", {
			pattern = "VeryLazy",
			callback = function()
				-- Setup some globals for debugging (lazy-loaded)
				_G.dd = function(...)
					Snacks.debug.inspect(...)
				end
				_G.bt = function()
					Snacks.debug.backtrace()
				end
			end,
		})
	end,
}
