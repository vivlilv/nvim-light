local Terminal = {}
Terminal.buf = nil
Terminal.win = nil

vim.keymap.set("n", "<C-Tab>", function()
	if Terminal.win and vim.api.nvim_win_is_valid(Terminal.win) then
		-- Close terminal if open
		vim.api.nvim_win_close(Terminal.win, true)
		Terminal.win = nil
		Terminal.buf = nil
	else
		-- Create a scratch buffer for terminal
		Terminal.buf = vim.api.nvim_create_buf(false, true)

		-- Calculate 80% height, leave 10% top/bottom margins
		local editor_height = vim.o.lines
		local editor_width = vim.o.columns
		local height = math.floor(editor_height * 0.8)
		local width = editor_width
		local row = math.floor(editor_height * 0.1)
		local col = 0

		-- Open floating window
		Terminal.win = vim.api.nvim_open_win(Terminal.buf, true, {
			relative = "editor",
			width = width,
			height = height,
			row = row,
			col = col,
			style = "minimal",
			border = "single",
		})

		-- Start terminal in the buffer
		vim.fn.termopen(vim.o.shell)

		-- jk to exit insert mode inside terminal
		vim.api.nvim_buf_set_keymap(Terminal.buf, "t", "jk", "<C-\\><C-n>", { noremap = true, silent = true })
	end
end, { desc = "Toggle 80% Floating Terminal with Ctrl+Tab" })
