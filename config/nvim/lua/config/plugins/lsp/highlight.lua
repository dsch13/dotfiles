local M = {}
local detach_augroup = vim.api.nvim_create_augroup("config-lsp-detach", { clear = true })
local highlight_groups = {}

vim.api.nvim_create_autocmd("LspDetach", {
	group = detach_augroup,
	callback = function(event)
		vim.api.nvim_buf_call(event.buf, vim.lsp.buf.clear_references)
		local group = highlight_groups[event.buf]
		if group then
			vim.api.nvim_clear_autocmds({ group = group, buffer = event.buf })
			highlight_groups[event.buf] = nil
		end
	end,
})

function M.highlight(event, client)
    if not event then return end
    if not client then return end

    if client and client:supports_method(vim.lsp.protocol.Methods.textDocument_documentHighlight) then
        local highlight_augroup = vim.api.nvim_create_augroup("config-lsp-highlight-" .. event.buf, { clear = true })
        highlight_groups[event.buf] = highlight_augroup
        vim.api.nvim_create_autocmd({ "CursorHold", "CursorHoldI" }, {
            buffer = event.buf,
            group = highlight_augroup,
            callback = vim.lsp.buf.document_highlight,
        })

        vim.api.nvim_create_autocmd({ "CursorMoved", "CursorMovedI" }, {
            buffer = event.buf,
            group = highlight_augroup,
            callback = vim.lsp.buf.clear_references,
        })

    end
end

return M
