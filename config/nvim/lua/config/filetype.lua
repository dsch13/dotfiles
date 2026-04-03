vim.filetype.add({
	extension = {
		razor = "razor",
		cshtml = "razor",
		axaml = "axaml",
		env = "sh",
	},
	filename = {
		[".env"] = "sh",
	},
	pattern = {
		["%.env%.[%w_.-]+"] = "sh",
	},
})
