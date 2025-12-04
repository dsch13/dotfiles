return {
	{
		"williamboman/mason.nvim",
		cmd = { "Mason", "MasonInstall", "MasonUninstall", "MasonUpdate", "MasonLog" },
		lazy = true,
		config = function()
			---@diagnostic disable-next-line: missing-fields
			require("mason").setup({
				registries = {
					"github:mason-org/mason-registry",
					"github:crashdummyy/mason-registry",
				},
				ui = {
					icons = {
						package_installed = "✓",
						package_pending = "➜",
						package_uninstalled = "✗",
					},
				},
			})
		end,
	},
	{
		"WhoIsSethDaniel/mason-tool-installer.nvim",
		dependencies = { "williamboman/mason.nvim" },
		config = function()
			local ensure_installed = {}
			vim.list_extend(ensure_installed, require("config.plugins.servers.dap"))
			vim.list_extend(ensure_installed, require("config.plugins.servers.formatter"))
			vim.list_extend(ensure_installed, require("config.plugins.servers.linter"))
			-- only include keys where install is nil or true
			vim.list_extend(
				ensure_installed,
				vim.tbl_filter(function(server)
					local lsp_config = require("config.plugins.servers.lsp")[server]
					return lsp_config == nil or lsp_config.install ~= false
				end, vim.tbl_keys(require("config.plugins.servers.lsp")))
			)

			require("mason-tool-installer").setup({
				ensure_installed = ensure_installed,
				auto_update = false,
				run_on_start = true,
			})
		end,
	},
}
