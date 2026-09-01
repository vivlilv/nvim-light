return {
	{
		"nvim-telescope/telescope.nvim",
		dependencies = { "nvim-lua/plenary.nvim" },

		config = function()
			local builtin = require("telescope.builtin")

			-- Find files (including hidden)
			vim.keymap.set("n", "<leader>ff", function()
				builtin.find_files() -- hidden = true
			end, { desc = "Telescope find files" })

			-- Live grep
			vim.keymap.set("n", "<leader>fg", builtin.live_grep, { desc = "Telescope live grep" })

			-- Buffers
			vim.keymap.set("n", "<leader>fb", builtin.buffers, { desc = "Telescope buffers" })

			-- Help tags
			vim.keymap.set("n", "<leader>fh", builtin.help_tags, { desc = "Telescope help tags" })
		end,
	},
}
