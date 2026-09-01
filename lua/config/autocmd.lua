local ag = vim.api.nvim_create_augroup

-- yank highlight
local highlight_group = ag("YankHighlight", { clear = true })
vim.api.nvim_create_autocmd("TextYankPost", {
	pattern = "*",
	callback = function()
		vim.highlight.on_yank({ timeout = 170 })
	end,
	group = highlight_group,
})

-- auto-reload files changed on disk (e.g. by Claude)
local reload_group = ag("AutoReload", { clear = true })
vim.api.nvim_create_autocmd({ "FocusGained", "BufEnter", "CursorHold" }, {
	command = "checktime",
	group = reload_group,
})
