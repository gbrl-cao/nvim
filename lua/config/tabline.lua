function _G.simple_tabline()
	local s = ""

	for i = 1, vim.fn.tabpagenr("$") do
		local winnr = vim.fn.tabpagewinnr(i)
		local buflist = vim.fn.tabpagebuflist(i)
		local bufnr = buflist[winnr]
		local bufname = vim.fn.bufname(bufnr)

		-- local ft = vim.fn.getbufvar(bufnr, "&filetype")

		local name
		name = bufname ~= "" and vim.fn.fnamemodify(bufname, ":t") or ("[No Name]")

		-- local ext = vim.fn.fnamemodify(bufname, ":e")

		local modified = vim.fn.getbufvar(bufnr, "&modified") == 1 and " [+]" or ""
		local is_selected = i == vim.fn.tabpagenr()
		local marker = is_selected and "*" or " "

		s = s .. (is_selected and "%#TabLineSel#" or "%#TabLine#")
		if i == 1 then
			s = s .. name .. marker .. modified .. " "
		else
			s = s .. " " .. name .. marker .. modified .. ""
		end
	end

	s = s .. "%#TabLineFill#"
	return s
end

vim.o.tabline = "%!v:lua.simple_tabline()"
