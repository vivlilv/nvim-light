return {
	"folke/trouble.nvim",
	opts = {},
	keys = {
		{ "<leader>xx", "<cmd>Trouble diagnostics toggle<cr>" },
		{ "<leader>xd", "<cmd>Trouble diagnostics toggle filter.buf=0<cr>" }, -- current file only
	},
}
