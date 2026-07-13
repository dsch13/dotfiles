--- @class ServerDefinition
--- @field cmd string
--- @field config table
--- @field disabled boolean
--- @field install boolean
--- @field mason string

--- @type ServerDefinition[]
return {
	basedpyright = {
		cmd = { "basedpyright-langserver", "--stdio" },
		config = {
			init_options = { provideFormatter = false },
		},
	},
	["bashls"] = {
		cmd = { "bash-language-server", "start" },
		mason = "bash-language-server",
		config = {
			filetypes = { "bash", "sh" },
		},
	},
	cssls = {
		cmd = { "vscode-css-language-server", "--stdio" },
		mason = "css-lsp",
	},
	html = {
		cmd = { "vscode-html-language-server", "--stdio" },
		mason = "html-lsp",
	},
	tailwindcss = {
		cmd = { "tailwindcss-language-server", "--stdio" },
		mason = "tailwindcss-language-server",
	},
	vue_ls = {
		cmd = { "vue-language-server", "--stdio" },
		mason = "vue-language-server",
	},
	lua_ls = {
		cmd = { "lua-language-server" },
		mason = "lua-language-server",
		config = {
			settings = {
				Lua = {
					diagnostics = { globals = { "vim" } },
					completion = { callSnippet = "Replace" },
				},
			},
		},
	},
	vtsls = {
		cmd = { "vtsls", "--stdio" },
		config = {
			settings = {
				vtsls = {
					tsserver = {
						globalPlugins = {
							{
								name = "@vue/typescript-plugin",
								location = vim.fn.stdpath("data")
									.. "/mason/packages/vue-language-server/node_modules/@vue/language-server",
								languages = { "vue" },
								configNamespace = "typescript",
							},
						},
					},
				},
			},
			filetypes = { "typescript", "javascript", "javascriptreact", "typescriptreact", "vue" },
		},
	},
	gopls = {
		cmd = { "gopls" },
	},
	roslyn = {
		disabled = true,
		install = false,
	},
	rust_analyzer = {
		cmd = { "rust-analyzer" },
		mason = "rust-analyzer",
	},
}
