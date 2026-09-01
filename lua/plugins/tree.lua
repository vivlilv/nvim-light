return {
	"nvim-tree/nvim-tree.lua",
	dependencies = { "nvim-tree/nvim-web-devicons" },

	config = function()
		require("nvim-tree").setup({
			view = { width = 30 },

			filters = {
				dotfiles = false, -- <-- show .Trash, .gitignore, etc.
				custom = {}, -- you can add extra patterns here
			},

			git = {
				ignore = false, -- already shows files that are in .gitignore
			},

			-- optional: automatically update tree when changing files
			update_focused_file = {
				enable = true,
				update_cwd = true,
			},

			-- Show empty directories (useful for a `tests/` folder that is still empty)
			renderer = {
				group_empty = false, -- <-- do NOT collapse empty dirs
			},

			-- Keep the tree in sync with the filesystem (helps when you create a dir from the terminal)
			filesystem_watchers = {
				enable = true,
				debounce_delay = 50,
			},
		})
	end,
}
