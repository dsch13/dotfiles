return {
	"folke/trouble.nvim",
	cmd = "Trouble",
	opts = {},
	keys = {
		{ "<leader>tt", "<cmd>Trouble diagnostics toggle<cr>", desc = "[T]rouble diagnostics" },
		{ "<leader>tb", "<cmd>Trouble diagnostics toggle filter.buf=0<cr>", desc = "[T]rouble [B]uffer diagnostics" },
		{ "<leader>ts", "<cmd>Trouble symbols toggle focus=false<cr>", desc = "[T]rouble [S]ymbols" },
		{ "<leader>tr", "<cmd>Trouble lsp toggle focus=false win.position=right<cr>", desc = "[T]rouble LSP references" },
		{ "<leader>tq", "<cmd>Trouble qflist toggle<cr>", desc = "[T]rouble [Q]uickfix" },
		{ "<leader>tl", "<cmd>Trouble loclist toggle<cr>", desc = "[T]rouble [L]oclist" },
	},
}
