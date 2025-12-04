local M = {}

local function resolve_python()
	local cwd = vim.fn.getcwd()

	-- 1) uv project python (check for project with pyproject.toml first)
	if
		vim.fn.executable("uv") == 1
		and (vim.fn.filereadable(cwd .. "/pyproject.toml") == 1 or vim.fn.filereadable(cwd .. "/uv.lock") == 1)
	then
		local ok, result = pcall(function()
			return vim.fn.systemlist({ "uv", "python", "find" })[1]
		end)
		if ok and result and result ~= "" and vim.fn.executable(result) == 1 then
			return result
		end
	end

	-- 2) Poetry venv
	if vim.fn.executable("poetry") == 1 then
		local ok, venv = pcall(function()
			return vim.fn.systemlist({ "poetry", "env", "info", "-p" })[1]
		end)
		if ok and venv and venv ~= "" then
			local p = venv .. "/bin/python"
			if vim.fn.executable(p) == 1 then
				return p
			end
		end
	end

	-- 3) .venv in project (works for uv, poetry, and other tools)
	local dotvenv = cwd .. "/.venv/bin/python"
	if vim.fn.executable(dotvenv) == 1 then
		return dotvenv
	end

	-- 4) Activated venv (VIRTUAL_ENV works with uv and other tools)
	local venv = os.getenv("VIRTUAL_ENV")
	if venv then
		local p = venv .. "/bin/python"
		if vim.fn.executable(p) == 1 then
			return p
		end
	end

	-- 5) Conda environment
	local conda_prefix = os.getenv("CONDA_PREFIX")
	if conda_prefix then
		local p = conda_prefix .. "/bin/python"
		if vim.fn.executable(p) == 1 then
			return p
		end
	end

	-- 6) General uv python find (if uv is available)
	if vim.fn.executable("uv") == 1 then
		local ok, result = pcall(function()
			return vim.fn.systemlist({ "uv", "python", "find" })[1]
		end)
		if ok and result and result ~= "" and vim.fn.executable(result) == 1 then
			return result
		end
	end

	-- 7) Fallback
	return vim.fn.exepath("python3") ~= "" and vim.fn.exepath("python3") or vim.fn.exepath("python")
end

local cached_python = nil
local function resolve_python_cached()
	if cached_python and vim.fn.executable(cached_python) == 1 then
		return cached_python
	end
	cached_python = resolve_python()
	return cached_python
end

M.setup = function(dap)
	-- Prefer Mason's debugpy adapter if present
	local mason_debugpy = vim.fn.stdpath("data") .. "/mason/packages/debugpy/venv/bin/python"
	local adapter_python = vim.fn.executable(mason_debugpy) == 1 and mason_debugpy or resolve_python()

	if os.getenv("TMUX") then
		dap.defaults.fallback.external_terminal = {
			command = "tmux",
			args = { "new-window" },
		}
	else
		-- Fallback for other terminals
		dap.defaults.fallback.external_terminal = {
			command = "x-terminal-emulator",
			args = { "-e" },
		}
	end

	dap.adapters.python = {
		type = "executable",
		command = adapter_python,
		args = { "-Xfrozen_modules=off", "-m", "debugpy.adapter" },
	}

	dap.configurations.python = {
		{
			type = "python",
			request = "launch",
			name = "Launch Application (uv + litestar)",
			module = "litestar",
			args = { "run" },
			pythonPath = function()
				return resolve_python_cached()
			end,
			console = "externalTerminal",
		},
		{
			type = "python",
			request = "launch",
			name = "Pytest file",
			module = "pytest",
			args = { "${file}" },
			pythonPath = function()
				return resolve_python_cached()
			end,
			console = "externalTerminal",
		},
	}
end

return M
