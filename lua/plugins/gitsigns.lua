return {
	"lewis6991/gitsigns.nvim",
	event = { "BufReadPre", "BufNewFile" },
	opts = {
		signs = {
			add = { text = "▎" },
			change = { text = "▎" },
			delete = { text = "" },
			topdelete = { text = "" },
			changedelete = { text = "▎" },
		},
		signcolumn = true, -- always show the sign column so it doesn't jump
		linehl = true, -- full-line green/red background (Cursor-like)
		word_diff = true, -- inline char-level highlight on changed lines
		attach_to_untracked = true, -- also highlight brand-new files Claude creates
		on_attach = function(bufnr)
			local gs = require("gitsigns")
			local function map(mode, l, r, desc)
				vim.keymap.set(mode, l, r, { buffer = bufnr, desc = desc })
			end
			-- navigate between Claude's changes
			map("n", "]h", function()
				gs.nav_hunk("next")
			end, "Next change/hunk")
			map("n", "[h", function()
				gs.nav_hunk("prev")
			end, "Prev change/hunk")
			-- review / accept / undo (avoid gd=definition, gr=references)
			map("n", "<leader>gp", gs.preview_hunk, "Preview hunk")
			map("n", "<leader>gu", gs.reset_hunk, "Undo (reset) hunk")
			map("n", "<leader>gU", gs.reset_buffer, "Undo whole buffer")
			map("n", "<leader>gs", gs.stage_hunk, "Stage hunk")
			map("n", "<leader>gv", gs.diffthis, "View diff of file")
		end,
	},
	config = function(_, opts)
		require("gitsigns").setup(opts)

		-- Cursor-style green/red colors for the gitsigns highlight groups.
		-- Re-applied on ColorScheme so a theme switch doesn't wipe them.
		local function set_hl()
			-- full-line backgrounds (linehl)
			vim.api.nvim_set_hl(0, "GitSignsAddLn", { bg = "#12351f" })
			vim.api.nvim_set_hl(0, "GitSignsChangeLn", { bg = "#2d2a1e" })
			vim.api.nvim_set_hl(0, "GitSignsDeleteLn", { bg = "#3a1d1f" })
			-- inline word-diff (brighter, sits on top of the line bg)
			vim.api.nvim_set_hl(0, "GitSignsAddInline", { bg = "#2f6d3f" })
			vim.api.nvim_set_hl(0, "GitSignsChangeInline", { bg = "#5a5326" })
			vim.api.nvim_set_hl(0, "GitSignsDeleteInline", { bg = "#6b2b2e" })
			-- sign-column glyphs
			vim.api.nvim_set_hl(0, "GitSignsAdd", { fg = "#4ec96a" })
			vim.api.nvim_set_hl(0, "GitSignsChange", { fg = "#d6c66a" })
			vim.api.nvim_set_hl(0, "GitSignsDelete", { fg = "#e05561" })
		end

		set_hl()
		vim.api.nvim_create_autocmd("ColorScheme", {
			group = vim.api.nvim_create_augroup("GitSignsColors", { clear = true }),
			callback = set_hl,
		})
	end,
}
