vim.o.background = "dark"
vim.o.termguicolors = true

vim.cmd("colorscheme dimmed_monokai")

vim.api.nvim_set_hl(0, "Normal", 		{ bg = "none" })
vim.api.nvim_set_hl(0, "NormalFloat", 	{ bg = "none", fg = "white" })
vim.api.nvim_set_hl(0, "NormalNC", 		{ bg = "none" })

vim.api.nvim_set_hl(0, "TabLine", 		{ bg = "none", fg = "gray" })
vim.api.nvim_set_hl(0, "TabLineSel", 	{ bg = "none", fg = "white", bold = true })
vim.api.nvim_set_hl(0, "TabLineFill", 	{ bg = "none" })

vim.api.nvim_set_hl(0, "LineNr", 		{ bg = "none", fg = "gray" })
vim.api.nvim_set_hl(0, "SignColumn", 	{ bg = "none" })
vim.api.nvim_set_hl(0, "MarkSignNumHL",	{ fg = "magenta" })

vim.api.nvim_set_hl(0, "PMenu", 		{ bg = "none" })
vim.api.nvim_set_hl(0, "PMenuSBar", 	{ bg = "none" })
vim.api.nvim_set_hl(0, "PMenuThumb", 	{ bg = "white" })
vim.api.nvim_set_hl(0, "PMenuSel", 		{ bg = "white", fg = "black" })
vim.api.nvim_set_hl(0, "BlinkCmpKind", 	{ bg = "none" })

vim.api.nvim_set_hl(0, "FloatBorder", 	{ bg = "none" })

vim.api.nvim_set_hl(0, "Visual", 		{ bg = "white", fg = "black" })
vim.api.nvim_set_hl(0, "StatusLine", 	{ bg = "white", fg = "black" })
vim.api.nvim_set_hl(0, "EndOfBuffer", 	{ fg = "#5f5fff" })
