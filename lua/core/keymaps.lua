local map = vim.keymap.set
local builtin = require("fzf-lua")
local opts = { noremap = true, silent = true }
local config = require('blink.cmp.config')

local open_current_dir = function()
    local buf_current_dir = vim.fs.dirname(vim.api.nvim_buf_get_name(0))
    vim.cmd("Open " .. buf_current_dir)
end


-- KEYMAPS
-- map({ "n", "v", "x" }, "<leader>o", "<Cmd>source %<CR>", { desc = "Source " .. vim.fn.expand("$MYVIMRC") })
map({ "n", "v", "x" }, "<leader>O", "<Cmd>restart %<CR>", { desc = "Restart nvim" })
map({ "n", "v", "x" }, "<CR>", ":", { desc = "Open command line" })
map({ "n", "v", "x" }, "<CR>", ":", { desc = "Open command line" })
map({ "n", "v", "x" }, "<leader>lf", vim.lsp.buf.format, { desc = "Format current buffer" })
map({ "n", "v", "x" }, "y", '"+y', { desc = "Format current buffer" })

map({ "n" }, "<leader>w", "<Cmd>update<CR>", { desc = "Update current buffer" })
map({ "n" }, "<leader>q", "<Cmd>quit<CR>", { desc = "Quit" })
map({ "n" }, "<C-f>", open_current_dir, { desc = "Open current directory" })
map({ "n" }, "<leader>e", "<Cmd>Oil<CR>", { desc = "Open oil" })
map({ "n" }, "<Esc>", "<Cmd>nohlsearch<CR>", opts)

map({ "n" }, "<Tab>", "<Cmd>tabnext<CR>", { desc = "Moving to the next tab" })
map({ "n" }, "<S-Tab>", "<Cmd>tabp<CR>", { desc = "Moving to the previous tab" })
map({ "n" }, "<leader>t", "<Cmd>tabnew<CR>", { desc = "Create new tab" })
for i = 1, 8 do
    map({ "n" }, "<leader>" .. i, i .. "gt", { desc = "Move to tab " .. i })
end

map({ "n" }, "<C-u>", "<C-u>zz", { desc = "Move half page up and center" })
map({ "n" }, "<C-d>", "<C-d>zz", { desc = "Move half page down and center" })
map({ "n" }, "n", "nzzzv")
map({ "n" }, "N", "Nzzzv")

map({ "n" }, "<M-i>", "<Cmd>vertical resize +5<CR>", { desc = "Vertical resize" })
map({ "n" }, "<M-m>", "<Cmd>vertical resize -5<CR>", { desc = "Vertical resize" })
map({ "n" }, "<M-d>", "<Cmd>resize +2<CR>", { desc = "Horizontal resize" })
map({ "n" }, "<M-e>", "<Cmd>resize -2<CR>", { desc = "Horizontal resize" })

map({ "n" }, "<leader>nn", "<Cmd>set number!<CR>", { desc = "Toggle line numbers" })
map({ "n" }, "<leader>nr", "<Cmd>set relativenumber!<CR>", { desc = "Toggle line relative numbers" })
map({ "n" }, "<leader>nw", "<Cmd>set wrap! | set linebreak! | set breakindent!<CR>", { desc = "Toggle line wrap" })

map({ "n" }, "<C-q>", ":copen<CR>", { desc = "Open quickfix list", silent = true })

map({ "n" }, "<C-i>", "<C-i>", { desc = "Jumplist forward" })

map({ "t" }, "<Esc>", [[<C-\><C-n>]], { noremap = true, silent = true, desc = "Quit terminal mode" })

function git_files() builtin.files({ no_ignore = true }) end

map({ "n", "v", "x" }, "<leader>f", builtin.files, { desc = "Find files" })

map({ "n" }, "<leader>st", builtin.builtin, { desc = "Telescope pickers" })
map({ "n" }, "<leader>sc", builtin.commands, { desc = "Show all commands" })
map({ "n" }, "<leader>sv", builtin.serverlist, { desc = "Show all commands" })
map({ "n" }, "<leader>sg", builtin.git_files, { desc = "Search git files" })
map({ "n" }, "<leader>sb", builtin.buffers, { desc = "Show current buffers" })
map({ "n" }, "<leader>si", builtin.grep_cword, { desc = "Search text under cursor" })
map({ "n" }, "<leader>so", builtin.oldfiles, { desc = "Search old files" })
map({ "n" }, "<leader>sh", builtin.help_tags, { desc = "Show commands descriptions" })
map({ "n" }, "<leader>sr", builtin.lsp_references, { desc = "LSP References" })
map({ "n" }, "<leader>sp", builtin.lsp_document_symbols, { desc = "LSP Document symbols" })
map({ "n" }, "<leader>sT", builtin.lsp_typedefs, { desc = "LSP Type Definitions" })
map({ "n" }, "<leader>sd", builtin.diagnostics_document, { desc = "Diagnostics of the actual buffer" })
map({ "n" }, "<leader>ss", builtin.grep_curbuf, { desc = "Fuzzy find in the current buffer" })
map({ "n" }, "<leader>sk", builtin.keymaps, { desc = "Show keymaps" })
map({ "n" }, "<leader>sq", builtin.quickfix, { desc = "Show quickfix list" })
map({ "n" }, "<leader>g", builtin.live_grep, { desc = "Live grep" })
map({ "n" }, "<leader>G", builtin.git_commits, { desc = "Show git commits in the current buffer and diff preview" })

map({ "n" }, "<leader>sa", function()
        require("fzf-lua").lsp_code_actions({
            winopts = {
                fullscreen = false,
                border = "single",
                height = 0.7,
                width = 0.7,
                preview = {
                    vertical = "up", border = "single"
                }
            }
        })
    end,
    { desc = "Show code actions" }
)

map({ "n", "i" }, "<C-Space>", function()
        config.completion.menu.auto_show = not config.completion.menu.auto_show
        require('blink.cmp').hide()
        vim.notify('Auto-show menu: ' .. tostring(config.completion.menu.auto_show))
    end,
    { desc = "Toggle auto completion menu show", silent = true })