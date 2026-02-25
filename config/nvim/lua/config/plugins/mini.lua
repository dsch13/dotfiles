return {
	{
		"echasnovski/mini.nvim",
		dependencies = {
			{
				"JoosepAlviste/nvim-ts-context-commentstring",
				lazy = true,
				opts = {
					enable_autocmd = false,
				},
			},
		},
		config = function()
			local statusline = require("mini.statusline")
			vim.api.nvim_set_hl(0, "StatuslineError", { link = "DiagnosticError" })
			vim.api.nvim_set_hl(0, "StatuslineWarn", { link = "DiagnosticWarn" })
			vim.api.nvim_set_hl(0, "StatuslineInfo", { link = "DiagnosticInfo" })
			vim.api.nvim_set_hl(0, "StatuslineHint", { link = "DiagnosticHint" })

			local function custom_location()
				local line = vim.fn.line(".")
				local col = vim.fn.virtcol(".")
				return string.format(" 󰗧 %d:%d", line, col)
			end

			local function macro_status()
				local rec = vim.fn.reg_recording()
				if rec ~= "" then
					return string.format("REC @%s", rec)
				end

				local exec = vim.fn.reg_executing()
				if exec ~= "" then
					return string.format("PLAY @%s", exec)
				end
			end

			statusline.setup({
				use_icons = true,
				content = {
					active = function()
						local mode, mode_hl = MiniStatusline.section_mode({})
						local git = MiniStatusline.section_git({})
						local filename = MiniStatusline.section_filename({})
						local fileinfo = MiniStatusline.section_fileinfo({})
						local location = custom_location()
						local macro = macro_status()

						local diagnostics_helper = require("config.plugins.lsp.diagnostics")
						local diagnostics = diagnostics_helper.lsp_diagnostics_summary()

						return statusline.combine_groups({
							{ hl = mode_hl, strings = { mode, macro } },
							{ hl = "Statusline", strings = { git } },
							{ hl = "Statusline", strings = { diagnostics } },
							{ hl = "Statusline", strings = { filename, "%=" } },
							{ hl = "Statusline", strings = { fileinfo } },
							{ hl = "Statusline", strings = { location } },
						})
					end,
				},
			})

			vim.api.nvim_create_autocmd("User", {
				pattern = "VeryLazy",
				callback = function()
					require("mini.comment").setup({
						options = {
							custom_commentstring = function()
								return require("ts_context_commentstring").calculate_commentstring()
									or vim.bo.commentstring
							end,
						},
					})
				end,
			})

			require("mini.surround").setup({
				mappings = {
					add = "sa", -- Add surrounding
					delete = "sd", -- Delete surrounding
					find = "sf", -- Find surrounding to the right
					find_left = "sF", -- Find surrounding to the left
					highlight = "sh", -- Highlight surrounding
					replace = "sr", -- Replace surrounding
				},
			})
		end,
	},
}
