return {
	"stevearc/conform.nvim",

	config = function()
		require("conform").setup({
			formatters_by_ft = {
				javascript = { "prettier" },
				typescript = { "prettier" },
				json = { "jq" },
				python = { "black" },
				lua = { "stylua" },
				go = { "goimports", "gofmt" },
			},

			format_on_save = {
				timeout_ms = 500,
				lsp_fallback = false,
			},
		})
	end,
}
