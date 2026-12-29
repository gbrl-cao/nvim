vim.cmd([[set mouse=]])
vim.cmd([[set guicursor=]])
vim.cmd([[set noswapfile]])
vim.opt.relativenumber = false
vim.opt.winborder = "single"
vim.opt.cursorcolumn = false
vim.opt.cursorline = false
vim.opt.smartindent = true
vim.opt.signcolumn = "no"
vim.opt.undofile = true
vim.opt.showtabline = 1
vim.opt.shiftwidth = 4
vim.opt.laststatus = 1
vim.opt.number = false
vim.opt.wrap = false
vim.opt.tabstop = 4

vim.opt.guicursor:append("v:hor15")

vim.g.mapleader = " "

-- PLUGINS
vim.pack.add({
	{ src = "https://github.com/chentoast/marks.nvim" },
	{ src = "https://github.com/stevearc/oil.nvim" },
	{ src = "https://github.com/refractalize/oil-git-status.nvim" },
	{ src = "https://github.com/nvim-treesitter/nvim-treesitter" },
	{ src = "https://github.com/ibhagwan/fzf-lua" },
	{ src = "https://github.com/nvim-lua/plenary.nvim" },
	{ src = "https://github.com/neovim/nvim-lspconfig" },
	{ src = "https://github.com/mason-org/mason.nvim" },
	{ src = "https://github.com/rafamadriz/friendly-snippets" },
	{ src = "https://github.com/saghen/blink.cmp",                version = "v1.10.2" },
	{ src = "https://github.com/nvim-mini/mini.surround",         version = "main" },
	{ src = "https://github.com/xheisenbugx/org.nvim" },
	{ src = "https://github.com/heilgar/nvim-http-client" }
})

-- FILE PATTERNS
vim.api.nvim_create_autocmd('BufWinEnter', {
	pattern = "*.tsx",
	group = vim.api.nvim_create_augroup("TS", { clear = true }),
	callback = function()
		vim.cmd([[set filetype=tsx]])
	end
})

vim.api.nvim_create_autocmd('FileType', {
	pattern = { "qf", "org" },
	callback = function(args)
		vim.keymap.set("n", "<CR>", "<CR>", { buffer = args.buf, noremap = true })
	end,
})

vim.treesitter.language.register('c_sharp', 'cs')
vim.api.nvim_create_autocmd('FileType', {
	pattern = {
		'lua', 'typescript', 'tsx', 'javascript',
		'c_sharp', 'cs', 'html', 'css',
		'json', 'yaml', 'python', 'markdown',
		'sql', 'java'
	},
	callback = function() vim.treesitter.start() end,
})

vim.diagnostic.config({
	signs = false,
	virtual_text = false,
	underline = true
})

-- PLUGINS SETUP
require("fzf-lua").setup({
	defaults = {
		file_icons = false,
		color_icons = true,
		fzf_opts = {
			["--color"] = "bw",
			["--style"] = "minimal",
			["--no-unicode"] = true
		}
	},
	winopts = {
		fullscreen = true,
		border = "none",
		treesitter = {
			enabled = true
		},
		preview = {
			border = "single",
			horizontal = "right:50%",
			title = true,
			title_pos = "right"
		},
	},
	files = { cwd_prompt = false },
	keymap = {
		fzf = {
			['ctrl-q'] = 'select-all+accept'
		}
	}
})
require("fzf-lua").register_ui_select()

require("oil").setup({
	win_options = {
		signcolumn = "yes:2"
	},
	lsp_file_methods = {
		enabled = true,
		timeout_ms = 1000,
		autosave_changes = true
	},
	columns = { "permissions", "size", "mtime" },
	float = {
		max_width = 0.3,
		max_height = 0.6,
	}
})
require("oil-git-status").setup()

require("marks").setup({
	default_mappings = true,
	mappings = {
		preview = "<leader>m"
	},
	builtin_marks = { "<", ">", "^" }
})

require("http_client").setup({
	split_direction = "left",
	create_keybindings = false
})

require("mason").setup()

-- LSP
vim.lsp.enable({
	'lua_ls', 'tsc', 'html', 'cssls', 'emmet_language_server', 'clangd'
})

require("blink.cmp").setup({
	completion = {
		menu = { auto_show = false, }
	},
	keymap = {
		preset = 'default',
		['<C-Space>'] = false,
		['<C-b>'] = { 'show', 'show_documentation', 'hide_documentation' },
		['<Tab>'] = {
			function(cmp)
				if cmp.snippet_active() then
					return cmp.accept()
				else
					return cmp.select_and_accept()
				end
			end,
			'snippet_forward',
			'fallback',
		},
	},
	cmdline = {
		keymap = {
			preset = 'cmdline',
			['<C-b>'] = { 'show', 'show_documentation', 'hide_documentation' },
		}
	},
	sources = {
		per_filetype = {
			sql = { 'snippets', 'dadbod', 'buffer' },
			mysql = { 'snippets', 'dadbod', 'buffer' },
			plsql = { 'snippets', 'dadbod', 'buffer' },
		},
		providers = {
			dadbod = { name = 'Dadbod', module = 'vim_dadbod_completion.blink' }
		},
	}
})

require("org").setup({
    org_directory = "~/notes",
    agenda_files = { "~/notes/**/*.org" },
    default_notes_file = "~/notes/inbox.org"
})

require("mini.surround").setup()

require("core.keymaps")
require("config.colorscheme")
require("config.tabline")
