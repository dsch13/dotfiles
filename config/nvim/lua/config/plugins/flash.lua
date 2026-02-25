return {
	"folke/flash.nvim",
	event = "VeryLazy",
	opts = {
		jump = {
			jumplist = false,
			autojump = true,
		},
		label = {
			uppercase = false,
			rainbow = {
				enabled = true,
			},
		},
		modes = {
			char = { enabled = false },
		},
	},
	keys = {
		{
			"<leader>j",
			mode = { "n", "x" },
			function()
				require("flash").jump()
			end,
			desc = "[J]ump (smart Flash)",
		},
		{
			"<leader>j",
			mode = "o",
			function()
				require("flash").remote()
			end,
			desc = "[J]ump (remote Flash)",
		},

		{
			"<leader>J",
			mode = { "n", "x", "o" },
			function()
				require("flash").treesitter()
			end,
			desc = "[J]ump (Flash Treesitter)",
		},
		{
			"r",
			mode = "o",
			function()
				require("flash").remote()
			end,
			desc = "[R]emote Flash",
		},
		{
			"R",
			mode = { "o", "x" },
			function()
				require("flash").treesitter_search()
			end,
			desc = "[R]egex Treesitter search",
		},
		{
			"<c-s>",
			mode = { "c" },
			function()
				require("flash").toggle()
			end,
			desc = "[F]lash search [T]oggle",
		},
	},
}
