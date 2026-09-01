local Terminal = {}
Terminal.buf = nil
Terminal.win = nil

vim.keymap.set("n", "<C-Tab>", function()
	-- If window is open, close it
	if Terminal.win and vim.api.nvim_win_is_valid(Terminal.win) then
		vim.api.nvim_win_close(Terminal.win, true)
		Terminal.win = nil
		return
	end

	-- If buffer exists but window is closed, reuse it
	if Terminal.buf and vim.api.nvim_buf_is_valid(Terminal.buf) then
		-- Reopen floating window with same buffer
		local editor_height = vim.o.lines
		local editor_width = vim.o.columns
		local height = math.floor(editor_height * 0.8)
		local width = editor_width
		local row = math.floor(editor_height * 0.1)
		local col = 0

		Terminal.win = vim.api.nvim_open_win(Terminal.buf, true, {
			relative = "editor",
			width = width,
			height = height,
			row = row,
			col = col,
			style = "minimal",
			border = "single",
		})

		return
	end

	-- Otherwise create new scratch buffer
	Terminal.buf = vim.api.nvim_create_buf(false, true)

	local editor_height = vim.o.lines
	local editor_width = vim.o.columns
	local height = math.floor(editor_height * 0.8)
	local width = editor_width
	local row = math.floor(editor_height * 0.1)
	local col = 0

	Terminal.win = vim.api.nvim_open_win(Terminal.buf, true, {
		relative = "editor",
		width = width,
		height = height,
		row = row,
		col = col,
		style = "minimal",
		border = "single",
	})

	-- Start terminal
	vim.fn.termopen(vim.o.shell)

	-- jk to exit insert mode
	vim.api.nvim_buf_set_keymap(Terminal.buf, "t", "jk", "<C-\\><C-n>", { noremap = true, silent = true })
end, { desc = "Toggle 80% Floating Terminal with Ctrl+Tab (persistent)" })
