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

		local lsp_servers = require("config.plugins.servers.lsp")
		for name, server in pairs(lsp_servers) do
			if server.install ~= false then
				table.insert(ensure_installed, server.mason or name)
			end
		end

			require("mason-tool-installer").setup({
				ensure_installed = ensure_installed,
				auto_update = false,
				run_on_start = true,
			})
		end,
	},
}
