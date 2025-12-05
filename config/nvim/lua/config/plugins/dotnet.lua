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
					handlers = rzls_enabled and require("rzls.roslyn_handlers") or nil,
					settings = {
						["csharp|inlay_hints"] = {
							csharp_enable_inlay_hints_for_implicit_object_creation = true,
							csharp_enable_inlay_hints_for_implicit_variable_types = true,

							dotnet_enable_references_code_lens = true,

							csharp_enable_inlay_hints_for_lambda_parameter_types = true,
							csharp_enable_inlay_hints_for_types = true,
							dotnet_enable_inlay_hints_for_indexer_parameters = true,
							dotnet_enable_inlay_hints_for_literal_parameters = true,
							dotnet_enable_inlay_hints_for_object_creation_parameters = true,
							dotnet_enable_inlay_hints_for_other_parameters = true,
							dotnet_enable_inlay_hints_for_parameters = true,
							dotnet_suppress_inlay_hints_for_parameters_that_differ_only_by_suffix = true,
							dotnet_suppress_inlay_hints_for_parameters_that_match_argument_name = true,
							dotnet_suppress_inlay_hints_for_parameters_that_match_method_intent = true,
						},
						["csharp|code_lens"] = {
							dotnet_enable_references_code_lens = true,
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
