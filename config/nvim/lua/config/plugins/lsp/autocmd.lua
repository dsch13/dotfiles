local M = {}

M.setup = function(event, client)
	local bufnr = event.buf
	local augroup = vim.api.nvim_create_augroup("config-lsp-buffer-" .. bufnr, { clear = true })

	local is_roslyn = client and (client.name == "roslyn" or client.name == "roslyn_ls")

	-- region roslyn auto insert
	if is_roslyn then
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

				vim.defer_fn(function()
					client:request("textDocument/_vs_onAutoInsert", params, function(err, result, _)
						if err or not result then
							return
						end
						vim.snippet.expand(result._vs_textEdit.newText)
					end, bufnr)
				end, 1)
			end,
		})

		-- region roslyn diagnostic refresh
		vim.api.nvim_create_autocmd("InsertLeave", {
			group = augroup,
			buffer = bufnr,
			desc = "Roslyn: refresh diagnostics for current buffer",
			callback = function()
				-- Only attempt if the client is still valid
				if not client or client.is_stopped() then
					return
				end
				local params = { textDocument = vim.lsp.util.make_text_document_params(bufnr) }
				client:request("textDocument/diagnostic", params, nil, bufnr)
			end,
		})
		-- endregion

		-- region roslyn dotnet restore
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
						lsp_client = { name = "roslyn" },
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
end

return M
