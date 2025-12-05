return {
	"rose-pine/neovim",
	name = "rose-pine",
	lazy = false,
	priority = 2000,
	config = function()
		vim.cmd.colorscheme("rose-pine-moon")

		vim.cmd([[
          hi Normal      guibg=#232136
          hi SignColumn  guibg=#232136
          hi LineNr      guibg=#232136
          hi VertSplit   guibg=#232136
          hi EndOfBuffer guibg=#232136
        ]])
	end,
}
