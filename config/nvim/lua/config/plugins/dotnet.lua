local function dotnet_root(fname)
	return vim.fs.root(fname, { "*.sln", "*.csproj", ".git" })
end

return {
	{
		"seblyng/roslyn.nvim",
		ft = { "cs", "razor" },
		event = { "BufReadPre", "BufNewFile" },
		dependencies = {},
		config = function()
			require("roslyn").setup({
				filewatching = "off",
				lock_target = true,
				config = {
					root_dir = dotnet_root,
					settings = {
						["csharp|background_analysis"] = {
							dotnet_analyzer_diagnostics_scope = "openFiles",
							dotnet_compiler_diagnostics_scope = "openFiles",
						},
						["csharp|inlay_hints"] = {
							csharp_enable_inlay_hints_for_types = true,

							csharp_enable_inlay_hints_for_implicit_object_creation = false,
							csharp_enable_inlay_hints_for_implicit_variable_types = false,
							csharp_enable_inlay_hints_for_lambda_parameter_types = false,

							dotnet_enable_inlay_hints_for_parameters = false,
							dotnet_enable_inlay_hints_for_indexer_parameters = false,
							dotnet_enable_inlay_hints_for_literal_parameters = false,
							dotnet_enable_inlay_hints_for_object_creation_parameters = false,
							dotnet_enable_inlay_hints_for_other_parameters = false,
						},
						["csharp|code_lens"] = {
							dotnet_enable_references_code_lens = false,
							dotnet_enable_tests_code_lens = false,
						},
						["csharp|symbol_search"] = {
							dotnet_search_reference_assemblies = true,
						},
					},
				},
			})
			vim.lsp.enable("roslyn", true)
		end,
	},
	-- {
	-- 	"tris203/tree-sitter-razor",
	-- 	ft = { "razor" },
	-- },
}
