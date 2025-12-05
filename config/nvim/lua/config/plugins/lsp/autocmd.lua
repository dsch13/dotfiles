local M = {}

M.setup = function(augroup)
	-- region roslyn auto insert
	vim.api.nvim_create_autocmd("LspAttach", {
		group = augroup,
		callback = function(args)
			local client = vim.lsp.get_client_by_id(args.data.client_id)
			local bufnr = args.buf

			if client and (client.name == "roslyn" or client.name == "roslyn_ls") then
				vim.api.nvim_create_autocmd("InsertCharPre", {
					group = augroup,
					desc = "Roslyn: Trigger an auto insert on '/'.",
					buffer = bufnr,
					callback = function()
						local char = vim.v.char

						if char ~= "/" then
							return
						end

						local row, col = unpack(vim.api.nvim_win_get_cursor(0))
						row, col = row - 1, col + 1
						local uri = vim.uri_from_bufnr(bufnr)

						local params = {
							_vs_textDocument = { uri = uri },
							_vs_position = { line = row, character = col },
							_vs_ch = char,
							_vs_options = {
								tabSize = vim.bo[bufnr].tabstop,
								insertSpaces = vim.bo[bufnr].expandtab,
							},
						}

						-- NOTE: We should send textDocument/_vs_onAutoInsert request only after
						-- buffer has changed.
						vim.defer_fn(function()
							client:request(
								---@diagnostic disable-next-line: param-type-mismatch
								"textDocument/_vs_onAutoInsert",
								params,
								function(err, result, _)
									if err or not result then
										return
									end

									vim.snippet.expand(result._vs_textEdit.newText)
								end,
								bufnr
							)
						end, 1)
					end,
				})
			end
		end,
	})
	-- endregion

	--region roslyn diagnostic refresh
	vim.api.nvim_create_autocmd({ "InsertLeave" }, {
		group = augroup,
		pattern = "*",
		callback = function()
			local clients = vim.lsp.get_clients({ name = "roslyn" })
			if not clients or #clients == 0 then
				return
			end

			local roslyn_client = clients[1]

			local client = assert(vim.lsp.get_client_by_id(roslyn_client.id))
			local buffers = vim.lsp.get_buffers_by_client_id(roslyn_client.id)
			for _, buf in ipairs(buffers) do
				local params = { textDocument = vim.lsp.util.make_text_document_params(buf) }
				client:request("textDocument/diagnostic", params, nil, buf)
			end
		end,
	})
	--endregion

	--region roslyn dotnet restore
	local handles = {}
	vim.api.nvim_create_autocmd("User", {
		group = augroup,
		pattern = "RoslynRestoreProgress",
		callback = function(ev)
			local token = ev.data.params[1]
			local handle = handles[token]
			if handle then
				handle:report({
					title = ev.data.params[2].state,
					message = ev.data.params[2].message,
				})
			else
				handles[token] = require("fidget.progress").handle.create({
					title = ev.data.params[2].state,
					message = ev.data.params[2].message,
					lsp_client = {
						name = "roslyn",
					},
				})
			end
		end,
	})

	vim.api.nvim_create_autocmd("User", {
		group = augroup,
		pattern = "RoslynRestoreResult",
		callback = function(ev)
			local handle = handles[ev.data.token]
			handles[ev.data.token] = nil

			if handle then
				handle.message = ev.data.err and ev.data.err.message or "Restore completed"
				handle:finish()
			end
		end,
	})
	-- endregion
end

return M
