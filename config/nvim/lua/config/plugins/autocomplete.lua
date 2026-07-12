return {
	"saghen/blink.cmp",
	version = "*",
	event = "InsertEnter",
	dependencies = {
		"rafamadriz/friendly-snippets",
		{
			"L3MON4D3/LuaSnip",
			version = "v2.*",
			config = function()
				require("luasnip.loaders.from_vscode").lazy_load()
				local luasnip = require("luasnip")
				local types = require("luasnip.util.types")

				luasnip.setup({
					exit_roots = true,
					region_check_events = "CursorMoved,CursorHold,InsertLeave",
					delete_check_events = "TextChanged,InsertLeave",
					ext_opts = {
						[types.insertNode] = {
							unvisited = {
								hl_group = "LuaSnipUnvisited",
								virt_text = { { "●", "LuaSnipUnvisited" } },
								virt_text_pos = "inline",
							},
							active = {
								hl_group = "LuaSnipActive",
								virt_text = { { "▶", "LuaSnipActive" } },
								virt_text_pos = "inline",
							},
						},
						[types.exitNode] = {
							unvisited = {
								hl_group = "LuaSnipUnvisited",
								virt_text = { { "●", "LuaSnipUnvisited" } },
								virt_text_pos = "inline",
							},
						},
						[types.choiceNode] = {
							unvisited = { hl_group = "LuaSnipUnvisited" },
							active = { hl_group = "LuaSnipChoiceActive" },
						},
					},
				})
				vim.api.nvim_set_hl(0, "LuaSnipUnvisited", { link = "Comment" })
				vim.api.nvim_set_hl(0, "LuaSnipActive", { link = "MatchParen" })
				vim.api.nvim_set_hl(0, "LuaSnipChoiceActive", { link = "Identifier" })

				local function remove_snippet(ft, keys)
					local existing_snippets = luasnip.get_snippets(ft)

					if existing_snippets then
						for _, key in ipairs(keys) do
							existing_snippets[key] = nil
						end
					end
				end

				remove_snippet("vue", {
					"voptions",
					"vdata",
					"vmethod",
					"vwatch",
					"vsetup",
					"vmodel",
					"vfilter",
					"vcreated",
					"vmounted",
					"vbeforeMount",
				})

				vim.keymap.set({ "i", "s" }, "<C-k>", function()
					luasnip.expand_or_jump()
				end, { silent = true })

				vim.keymap.set({ "i", "s" }, "<C-j>", function()
					luasnip.jump(-1)
				end, { silent = true })

				vim.keymap.set({ "i", "s" }, "<C-l>", function()
					if luasnip.choice_active() then
						luasnip.change_choice(1)
					end
				end, { silent = true })
			end,
		},
	},
	---@module "blink.cmp"
	---@type blink.cmp.Config
	opts = {
		keymap = {
			preset = "default",
			["<C-q>"] = { "hide" },
		},
		snippets = {
			preset = "luasnip",
			expand = function(snippet)
				require("luasnip").lsp_expand(snippet)
			end,
			active = function()
				return require("luasnip").in_snippet()
			end,
			jump = function(direction)
				require("luasnip").jump(direction)
			end,
		},
		appearance = {
			nerd_font_variant = "mono",
		},
		sources = {
			default = { "lsp", "path", "snippets", "buffer" },
			providers = {
				-- avante = {
				-- 	module = "blink-cmp-avante",
				-- 	name = "Avante",
				-- },
				lsp = {
					score_offset = 10,
				},
				snippets = {
					score_offset = 5,
				},
				path = {
					score_offset = 3,
				},
				buffer = {
					min_keyword_length = 3,
					score_offset = -3,
				},
			},
		},
		cmdline = {
			enabled = true,
			keymap = { preset = "default" },
			completion = {
				menu = { auto_show = true },
			},
		},
		signature = {
			enabled = true,
			window = { border = "rounded" },
		},
		fuzzy = { implementation = "prefer_rust" },
		completion = {
			documentation = {
				auto_show = true,
				auto_show_delay_ms = 150,
				window = { border = "rounded" },
			},
			menu = {
				border = "rounded",
				draw = {
					columns = {
						{ "kind_icon", gap = 1 },
						{ "label" },
						{ "kind" },
						{ "source_icon" },
					},
					components = {
						source_icon = {
							ellipsis = false,
							text = function(ctx)
								local source_icons = {
									lsp = "󰿘",
									path = "󰉋",
									snippets = "",
									buffer = "󰈙",
									cmdline = "",
									luasnip = "",
									copilot = "",
									avante = "",
									lazydev = "󰒲",
									nvim_lsp = "󰿘",
									treesitter = "",
									emoji = "󰞅",
									calc = "󰃬",
									spell = "󰓆",
									dictionary = "󰂺",
									git = "",
									tags = "",
									omni = "󰮄",
								}
								return source_icons[ctx.source_name:lower()] or "󰜟"
							end,
						},
					},
				},
			},
			ghost_text = { enabled = false },
		},
	},
	opts_extend = { "sources.default" },
}
