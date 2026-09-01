local map = vim.keymap.set

-- toggle file tree
map("n", "<leader>e", ":NvimTreeToggle<CR>")
-- focus tree
map("n", "<leader>f", ":NvimTreeFocus<CR>")

vim.keymap.set("n", "K", vim.lsp.buf.hover)
vim.keymap.set("n", "gd", vim.lsp.buf.definition)
vim.keymap.set("n", "gr", vim.lsp.buf.references)
vim.keymap.set("n", "<leader>rn", vim.lsp.buf.rename)

--Jump between objects in file)
vim.keymap.set("n", "<leader>j", function()
	require("telescope.builtin").lsp_document_symbols()
end, { desc = "Document Symbols" })

-- Window navigation
vim.keymap.set("n", "<C-h>", "<C-w>h", { desc = "Go to left window" })
vim.keymap.set("n", "<C-j>", "<C-w>j", { desc = "Go to lower window" })
vim.keymap.set("n", "<C-k>", "<C-w>k", { desc = "Go to upper window" })
vim.keymap.set("n", "<C-l>", "<C-w>l", { desc = "Go to right window" })

-- Terminal window navigation
vim.keymap.set("t", "<C-h>", "<C-\\><C-N><C-w>h", { desc = "Go to left window from terminal" })
vim.keymap.set("t", "<C-j>", "<C-\\><C-N><C-w>j", { desc = "Go to lower window from terminal" })
vim.keymap.set("t", "<C-k>", "<C-\\><C-N><C-w>k", { desc = "Go to upper window from terminal" })
vim.keymap.set("t", "<C-l>", "<C-\\><C-N><C-w>l", { desc = "Go to right window from terminal" })

-- Tab navigation
vim.keymap.set("n", "<leader>[", "<cmd>BufferLineCyclePrev<CR>")
vim.keymap.set("n", "<leader>]", "<cmd>BufferLineCycleNext<CR>")

-- delete without yanking
vim.keymap.set({ "n", "v" }, "d", '"_d')
vim.keymap.set({ "n", "v" }, "D", '"_D')
vim.keymap.set({ "n", "v" }, "x", '"_x')
-- paste without overwriting register
vim.keymap.set("x", "<leader>p", '"_dP')

-- "Cut" (Delete + Copy) using the 'm' key
-- 'm' is normally for marks, but 'd' is now free-ish.
-- This feels like "Move to register"
vim.keymap.set({ "n", "v" }, "m", "d")
vim.keymap.set("n", "mm", "dd")
vim.keymap.set({ "n", "v" }, "M", "d$")

-- 2. Move Mark functionality to <leader>m
-- This lets you do <leader>ma to set mark 'a'
vim.keymap.set("n", "<leader>m", "m", { desc = "Set Mark" })

-- Instead of 'a or `a, you can use <leader>'a
vim.keymap.set("n", "<leader>'", "`", { desc = "Jump to Mark" })

-- 4. Paste without overwriting register
vim.keymap.set("x", "<leader>p", '"_dP')

vim.api.nvim_set_hl(0, "CursorLine", { bg = "#2a2d3a" }) -- the line bg
vim.api.nvim_set_hl(0, "CursorLineNr", { fg = "#e0af68", bold = true }) -- the line number
