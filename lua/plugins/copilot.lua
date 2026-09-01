return {
	"zbirenbaum/copilot.lua",
	dependencies = {
		"copilotlsp-nvim/copilot-lsp",
	},
	cmd = "Copilot",
	event = "InsertEnter",
	config = function()
		require("copilot").setup({
			suggestion = {
				enabled = true,
				auto_trigger = true,
				keymap = {
					accept = false, -- disable built-in, we'll map manually
					next = "<M-j>",
					prev = "<M-k>",
					dismiss = "<C-;>",
				},
			},
			panel = {
				enabled = true,
			},
		})

		-- Smart Tab: accept copilot suggestion if visible, else fallback to normal Tab
		vim.keymap.set("i", "<Tab>", function()
			if require("copilot.suggestion").is_visible() then
				require("copilot.suggestion").accept()
			else
				vim.api.nvim_feedkeys(vim.api.nvim_replace_termcodes("<Tab>", true, false, true), "n", false)
			end
		end, { desc = "Accept Copilot suggestion or fallback Tab" })
	end,
}
