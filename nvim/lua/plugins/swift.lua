return {
  {
    "neovim/nvim-lspconfig",
    opts = {
      servers = {
        sourcekit = {
          -- 1. Silence the "No Handler" warnings
          handlers = {
            ["workspace/diagnostic/refresh"] = function()
              return vim.NIL
            end,
          },
          -- 2. Force SourceKit to stay alive longer
          timeout = 60000,
          capabilities = {
            workspace = {
              didChangeWatchedFiles = { dynamicRegistration = true },
            },
          },
          -- 3. Prevent the snacks.nvim crash by disabling semantic tokens
          -- (often the cause of the nil registration error)
          on_attach = function(client, _)
            client.server_capabilities.semanticTokensProvider = nil
          end,
        },
      },
    },
  },

  {
    "wojciech-kulik/xcodebuild.nvim",
    dependencies = { "nvim-telescope/telescope.nvim", "MunifTanjim/nui.nvim" },
    config = function()
      require("xcodebuild").setup({
        show_warnings = false, -- Reduce noise in your logs
        lsp_timeout = 30000,
      })
    end,
  },
}
