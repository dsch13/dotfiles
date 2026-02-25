-- lsp/diagnostics.lua
local M = {}

local diag_cache = { 0, 0, 0, 0 } -- {error, warn, info, hint}

local function update_cache(bufnr)
	local counts = vim.diagnostic.count(bufnr)
	diag_cache[1] = counts[vim.diagnostic.severity.ERROR] or 0
	diag_cache[2] = counts[vim.diagnostic.severity.WARN] or 0
	diag_cache[3] = counts[vim.diagnostic.severity.INFO] or 0
	diag_cache[4] = counts[vim.diagnostic.severity.HINT] or 0
end

function M.setup_diagnostics()
	vim.diagnostic.config({
		virtual_text = { spacing = 4, prefix = "●" },
		signs = true,
		underline = true,
		update_in_insert = false,
		severity_sort = true,
	})

	local group = vim.api.nvim_create_augroup("config-diagnostics", { clear = true })
	vim.api.nvim_create_autocmd("DiagnosticChanged", {
		group = group,
		callback = function(args)
			update_cache(args.buf)
		end,
	})

	-- initialize for current buffer
	update_cache(0)
end

function M.lsp_diagnostics_summary()
	local icons = {
		error = "%#StatuslineError#",
		warn = "%#StatuslineWarn#",
		info = "%#StatuslineInfo#",
		hint = "%#StatuslineHint#",
	}

	local e, w, i = diag_cache[1], diag_cache[2], diag_cache[3]
	return string.format("%s %d %s %d %s %d", icons.error, e, icons.warn, w, icons.info, i)
end

return M
