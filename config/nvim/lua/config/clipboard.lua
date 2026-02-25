local M = {}

local function has_osc52()
	return pcall(require, "vim.ui.clipboard.osc52")
end

local function enable_system_clipboard()
	vim.g.clipboard = nil
	vim.opt.clipboard = "unnamedplus"
end

local function enable_osc52_clipboard()
	local ok, osc52 = pcall(require, "vim.ui.clipboard.osc52")
	if not ok then
		vim.notify("OSC52 clipboard not available", vim.log.levels.WARN)
		return false
	end

	vim.g.clipboard = {
		name = "OSC52",
		copy = {
			["+"] = osc52.copy("+"),
			["*"] = osc52.copy("*"),
		},
		paste = {
			["+"] = osc52.paste("+"),
			["*"] = osc52.paste("*"),
		},
	}

	vim.opt.clipboard = "unnamedplus"
	return true
end

local function is_ssh()
	return vim.env.SSH_TTY ~= nil or vim.env.SSH_CONNECTION ~= nil
end

local function is_remote_tmux()
	return vim.env.TMUX ~= nil and is_ssh()
end

local function auto_clipboard()
	if is_remote_tmux() or is_ssh() then
		if has_osc52() then
			local ok = enable_osc52_clipboard()
			if ok then
				vim.notify("Clipboard: OSC52 (SSH)", vim.log.levels.DEBUG)
				return
			end
		end

		vim.opt.clipboard = "unnamedplus"
		vim.notify("Clipboard: SSH detected, OSC52 unavailable; check tmux/terminal passthrough", vim.log.levels.DEBUG)
		return
	end

	enable_system_clipboard()
	vim.notify("Clipboard: system (local)", vim.log.levels.DEBUG)
end

vim.api.nvim_create_user_command("ClipAuto", auto_clipboard, {})
vim.api.nvim_create_user_command("ClipOsc52", function()
	if enable_osc52_clipboard() then
		vim.notify("Clipboard: OSC52 forced", vim.log.levels.DEBUG)
	end
end, {})
vim.api.nvim_create_user_command("ClipSystem", function()
	enable_system_clipboard()
	vim.notify("Clipboard: system forced", vim.log.levels.DEBUG)
end, {})

auto_clipboard()
vim.api.nvim_create_autocmd("UIEnter", { callback = auto_clipboard })

return M
