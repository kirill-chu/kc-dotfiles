return {
  {
    "mason-org/mason.nvim",
    opts = {},
    config = function()
      require("mason").setup()
    end
  },
  {
    "mason-org/mason-lspconfig.nvim",
    opts = {},
    --  dependencies = {
      --    { "mason-org/mason.nvim", opts = {} },
      --    "neovim/nvim-lspconfig",
      --  },
      config = function()
        require("mason-lspconfig").setup({
          ensure_installed = { "lua_ls", "pyright" }
        })
      end
    },
    {
      "neovim/nvim-lspconfig",
      config = function()

        local capabilities = require("blink.cmp").get_lsp_capabilities()
        vim.lsp.config("*", {
          capabilities = capabilities,
        })
        vim.lsp.enable({
          "lua_ls",
          "pyright",
        })

        vim.api.nvim_create_autocmd("LspAttach", {
          callback = function(ev)
            local opts = { buffer = ev.buf }
            vim.keymap.set("n", "K", vim.lsp.buf.hover, opts)
            vim.keymap.set("n", "<leader>ca", vim.lsp.buf.code_action, opts)
          end,
        })
      end
    }
  }
