return {
  {
    "williamboman/mason.nvim",
    lazy = false,
    config = function()
      require("mason").setup()
    end,
  },
  {
    "williamboman/mason-lspconfig.nvim",
    lazy = false,
    opts = {
      auto_install = true,
      ensure_installed = {"lua_ls", "clangd", "texlab", "rust_analyzer", "verible"},
    },
  },
  {
    "neovim/nvim-lspconfig",
    lazy = false,
    config = function()
      local capabilities = require('cmp_nvim_lsp').default_capabilities()

      -- nvim 0.11+: native vim.lsp.config/enable; older: nvim-lspconfig framework
      local servers = { "ts_ls", "solargraph", "html", "lua_ls", "clangd", "dockerls", "texlab", "pyright", "rust_analyzer", "verible" }
      if vim.lsp.config and vim.lsp.enable then
        vim.lsp.config("*", { capabilities = capabilities })
        vim.lsp.enable(servers)
      else
        local lspconfig = require("lspconfig")
        for _, server in ipairs(servers) do
          -- ts_ls was called tsserver in older nvim-lspconfig
          if server == "ts_ls" and not lspconfig.ts_ls then server = "tsserver" end
          lspconfig[server].setup({ capabilities = capabilities })
        end
      end

      vim.keymap.set("n", "K", vim.lsp.buf.hover, {})
      vim.keymap.set("n", "<leader>gd", vim.lsp.buf.definition, {})
      vim.keymap.set("n", "<leader>gr", vim.lsp.buf.references, {})
      vim.keymap.set("n", "<leader>ca", vim.lsp.buf.code_action, {})
    end,
  },
}
