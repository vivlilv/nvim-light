return {
	"ellisonleao/gruvbox.nvim",
	priority = 1001,
	config = function()
		require("gruvbox").setup({
			contrast = "medium",
			transparent_mode = false,
		})
		vim.cmd.colorscheme("tokyonight")
		vim.g.current_colorscheme = "tokyonight"

		function ToggleTheme()
			if vim.g.current_colorscheme == "gruvbox" then
				vim.cmd("colorscheme tokyonight")
				vim.g.current_colorscheme = "tokyonight"
			else
				vim.cmd("colorscheme gruvbox")
				vim.g.current_colorscheme = "gruvbox"
			end
		end

		-- Optional: Map to a key (e.g., <leader>tt)
		vim.keymap.set("n", "<leader>tt", ToggleTheme, { desc = "Toggle theme" })
	end,
}
