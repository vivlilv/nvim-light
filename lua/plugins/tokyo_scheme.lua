return {
	{
		"folke/tokyonight.nvim",
		lazy = false,
		priority = 1000,
		opts = {
			style = "night", -- Choose from: "storm", "night", "day", "moon"
			transparent = false,
			terminal_colors = true,
			styles = {
				comments = { italic = true },
				functions = {},
				keywords = { italic = true },
				sidebars = "dark",
				floats = "dark",
			},
		},
	},
}
