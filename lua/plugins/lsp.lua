return {
	{
		"williamboman/mason.nvim",
		config = function()
			require("mason").setup()
		end,
	},
	{
		"williamboman/mason-lspconfig.nvim",
		dependencies = {
			"williamboman/mason.nvim",
			"neovim/nvim-lspconfig",
		},
		config = function()
			require("mason-lspconfig").setup({
				ensure_installed = {
					"ts_ls", -- javascript / typescript
					"pyright", -- python
					"rust_analyzer", -- rust
					"jsonls", -- json
					"marksman", -- markdown/txt
					"lua_ls", -- lua
					"gopls", -- go
					"csharp_ls", -- c#
				},
			})

			local servers = {
				"lua_ls",
				"ts_ls",
				"pyright",
				"rust_analyzer",
				"jsonls",
				"marksman",
				"gopls",
				"csharp_ls",
			}
			local server_settings = {
				gopls = {
					analyses = { unusedparams = true, shadow = true },
					staticcheck = true,
					gofumpt = true,
				},
			}

			for _, server in ipairs(servers) do
				vim.lsp.enable(server)
				-- apply settings if defined
				if server_settings[server] then
					vim.lsp.config(server, { settings = { [server] = server_settings[server] } })
				end
			end

			-- keymaps when LSP attaches to a buffer
			vim.api.nvim_create_autocmd("LspAttach", {
				callback = function(args)
					local opts = { buffer = args.buf }
					vim.keymap.set("n", "gd", vim.lsp.buf.definition, opts)
					vim.keymap.set("n", "K", vim.lsp.buf.hover, opts)
					vim.keymap.set("n", "<leader>rn", vim.lsp.buf.rename, opts)
					vim.keymap.set("n", "<leader>ca", vim.lsp.buf.code_action, opts)
					vim.keymap.set("n", "[d", vim.diagnostic.goto_prev, opts)
					vim.keymap.set("n", "]d", vim.diagnostic.goto_next, opts)
				end,
			})

			-- diagnostics display
			vim.diagnostic.config({
				virtual_text = {
					prefix = "●",
					spacing = 4,
				},
				signs = true,
				underline = true,
				update_in_insert = false,
				severity_sort = true,
			})
		end,
	},
}
