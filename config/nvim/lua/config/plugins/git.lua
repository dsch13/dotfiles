return {
	{
		"tpope/vim-fugitive",
		keys = {
			{ "<leader>gc", vim.cmd.Git, desc = "[G]it [C]ommand" },
			{ "<leader>gg", ":Ggrep ''<left>", desc = "[G]it [G]rep" },
			{ "<leader>gs", ":Git status<CR>", desc = "[G]it [S]tatus" },
			{ "<leader>gb", ":Git blame<CR>", desc = "[G]it [B]lame" },
		},
		cmd = { "Git", "G" },
		config = function()
			local fugitive = vim.api.nvim_create_augroup("config-fugitive", { clear = true })

			vim.api.nvim_create_autocmd("BufWinEnter", {
				desc = "add keymaps to fugitive window",
				group = fugitive,
				pattern = "*",
				callback = function(evt)
					if vim.bo[evt.buf].filetype ~= "fugitive" then
						return
					end

					local bufnr = vim.api.nvim_get_current_buf()
					local opts = { buffer = bufnr, remap = false }

					vim.keymap.set("n", "<leader>P", function()
						vim.cmd.Git("push")
					end, { desc = "git [P]ush", unpack(opts) })

					vim.keymap.set("n", "<leader>p", function()
						vim.cmd.Git({ "pull" })
					end, { desc = "git [P]ull", unpack(opts) })

					vim.keymap.set("n", "<leader>o", ":Git push -u origin ", opts)
				end,
			})

			vim.keymap.set("n", "<leader>gth", "<cmd>diffget //2<CR>", { desc = "[G]it [T]ake Left " })
			vim.keymap.set("n", "<leader>gtl", "<cmd>diffget //3<CR>", { desc = "[G]it [T]ake Right " })
		end,
	},
	{
		"lewis6991/gitsigns.nvim",
		event = { "BufReadPre", "BufNewFile" },
		opts = {
			signs = {
				add = { text = "+" },
				change = { text = "~" },
				delete = { text = "_" },
				topdelete = { text = "‾" },
				changedelete = { text = "~" },
			},
			current_line_blame = false,
			current_line_blame_opts = {
				delay = 300,
				virt_text_pos = "eol",
			},
			on_attach = function(bufnr)
				vim.keymap.set("n", "<leader>tB", "<cmd>Gitsigns toggle_current_line_blame<CR>", {
					buffer = bufnr,
					desc = "[T]oggle git [B]lame line",
				})
			end,
		},
	},
	{
		"sindrets/diffview.nvim",
		cmd = { "DiffviewOpen", "DiffviewFileHistory", "DiffviewClose" },
		keys = {
			{ "<leader>gfh", "<cmd>DiffviewFileHistory %<CR>", desc = "[G]it [F]ile [H]istory" },
			{ "<leader>grh", "<cmd>DiffviewFileHistory<CR>", desc = "[G]it [R]epo [H]istory" },
			{ "<leader>gdo", "<cmd>DiffviewOpen<CR>", desc = "[G]it [D]iff [O]pen" },
			{ "<leader>gdc", "<cmd>DiffviewClose<CR>", desc = "[G]it [D]iff [C]lose" },
			{ "<leader>gSl", ":DiffviewFileHistory --grep=", desc = "[G]it [S]earch [L]og" },
			{ "<leader>gSc", ":DiffviewFileHistory -S ", desc = "[G]it [S]earch [C]hanges" },
		},
		opts = {},
	},
	{
		"rbong/vim-flog",
		dependencies = { "tpope/vim-fugitive" },
		cmd = { "Flog", "Flogsplit" },
		keys = {
			{ "<leader>gB", "<cmd>Flog<CR>", desc = "[G]it [B]ranch graph" },
			{ "<leader>gfb", "<cmd>Flog -path=%<CR>", desc = "[G]it [F]ile [B]ranch graph" },
		},
		init = function()
			vim.g.flog_default_opts = {
				format = "%ad [%h] {%an}%d %s",
				date = "short",
			}
		end,
	},
}
