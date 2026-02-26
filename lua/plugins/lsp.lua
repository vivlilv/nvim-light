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
          "ts_ls",      -- javascript / typescript
          "pyright",    -- python
          "jsonls",     -- json
          "marksman",   -- markdown/txt
        },
      })


      local servers = {
        "lua_ls",
        "ts_ls",
        "pyright",
        "jsonls",
        "marksman",
      }

      for _, server in ipairs(servers) do
        vim.lsp.enable(server)
      end
    end,
  },
}
