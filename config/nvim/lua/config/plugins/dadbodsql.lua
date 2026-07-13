return {
	"tpope/vim-dadbod",
	dependencies = {
		{ "kristijanhusak/vim-dadbod-ui", lazy = true },
		{ "kristijanhusak/vim-dadbod-completion", ft = { "sql", "mysql", "plsql" }, lazy = true },
	},
	cmd = {
		"DBUI",
		"DBUIToggle",
		"DBUIAddConnection",
		"DBUIFindBuffer",
	},
	init = function()
		if require("config.utils").isModuleAvailable("config.plugins.sql.connections") then
			require("config.plugins.sql.connections").setup()
		end

		vim.g.db_ui_use_nerd_fonts = 1
		vim.g.db_ui_use_nvim_notify = 1
		vim.g.db_ui_execute_on_save = 0
		vim.g.db_ui_save_location = vim.fn.stdpath("data") .. "/dadbod_ui"

		vim.api.nvim_create_autocmd("FileType", {
			pattern = { "sql", "mysql", "plsql" },
			callback = function()
				vim.bo.omnifunc = "vim_dadbod_completion#omni"
				vim.keymap.set(
					"n",
					"<leader>se",
					"<Plug>(DBUI_ExecuteQuery)",
					{ buffer = true, desc = "[S]ql [E]xecute (buffer)" }
				)
				vim.keymap.set(
					"v",
					"<leader>se",
					"<Plug>(DBUI_ExecuteQuery)",
					{ buffer = true, desc = "[S]ql [E]xecute (selection)" }
				)
			end,
		})
	end,
}
