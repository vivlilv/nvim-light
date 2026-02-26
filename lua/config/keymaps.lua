local map = vim.keymap.set

-- toggle file tree
map("n", "<leader>t", ":NvimTreeToggle<CR>")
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
vim.keymap.set("n", "<leader>h", ":tabprevious<CR>", { desc = "Previous Tab" })
vim.keymap.set("n", "<leader>l", ":tabnext<CR>", { desc = "Next Tab" })
