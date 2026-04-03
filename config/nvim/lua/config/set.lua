-- setup line numbering
vim.opt.number = true
vim.opt.relativenumber = true
vim.opt.cursorline = true
vim.opt.cursorlineopt = "number"
vim.opt.signcolumn = "yes"

-- setup tabsize
vim.opt.tabstop = 4
vim.opt.softtabstop = 4
vim.opt.shiftwidth = 4
vim.opt.expandtab = true
vim.opt.smartindent = true

--Swap and undo
vim.opt.swapfile = false
vim.opt.backup = false
local undodir = vim.fn.stdpath("state") .. "/undo"
vim.fn.mkdir(undodir, "p")
vim.opt.undodir = undodir
vim.opt.undofile = true

-- Display settings
vim.opt.termguicolors = true
vim.opt.winborder = "rounded"
vim.opt.wrap = true
vim.opt.showbreak = "↪ "
vim.opt.breakindent = true
vim.opt.laststatus = 3

-- enable mouse
vim.opt.mouse = "a"

-- decrease update time
vim.opt.updatetime = 50
vim.opt.timeoutlen = 200

-- show whitespace characters
vim.opt.list = true
vim.opt.listchars = { tab = "» ", trail = "·", nbsp = "␣" }

-- live preview substitutions
vim.opt.inccommand = "split"

-- keep 10 lines between cursor and edge of screen
vim.opt.scrolloff = 15
vim.opt.sidescrolloff = 15

-- make searching case insensitive
vim.opt.ignorecase = true
vim.opt.smartcase = true
vim.opt.hlsearch = true

-- highlight on yank
vim.api.nvim_create_autocmd("TextYankPost", {
	desc = "Highlight when yanking (copying) text",
	group = vim.api.nvim_create_augroup("highlight-yank", { clear = true }),
	callback = function()
		vim.hl.on_yank()
	end,
})

-- set commentstring for .env files
vim.api.nvim_create_autocmd({"BufEnter", "BufFilePost"}, {
    pattern = {".env", ".env.*", "*.env"},
    callback = function()
        vim.bo.commentstring = "# %s"
    end,
})
