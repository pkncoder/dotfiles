return {
  -- 1. Treesitter syntax highlighting
  {
    "nvim-treesitter/nvim-treesitter",
    opts = { ensure_installed = { "glsl" } },
  },

  -- 2. LSP (clangd configured for GLSL)
  {
    "neovim/nvim-lspconfig",
    opts = {
      servers = {
        clangd = {
          filetypes = {
            "cuda",
            "proto",
            "glsl",
            "vert",
            "frag",
            "comp",
            "geom",
            "tesc",
            "tese",
          },
          handlers = {
            ["textDocument/publishDiagnostics"] = function(err, result, ctx, config)
              local uri = result and result.uri
              if uri then
                local bufnr = vim.uri_to_bufnr(uri)
                local ft = vim.bo[bufnr].filetype
                local glsl_fts =
                  { glsl = true, vert = true, frag = true, comp = true, geom = true, tesc = true, tese = true }
                if glsl_fts[ft] and result.diagnostics then
                  result.diagnostics = vim.tbl_filter(function(diag)
                    -- Ignore C++ preprocessor errors caused by GLSL's #version directive
                    return not diag.message:match("invalid preprocessing directive")
                  end, result.diagnostics)
                end
              end
              vim.lsp.diagnostic.on_publish_diagnostics(err, result, ctx, config)
            end,
          },
        },
      },
    },
  },

  -- 3. Linter (glslangValidator via nvim-lint)
  {
    "mfussenegger/nvim-lint",
    opts = function(_, opts)
      opts.linters_by_ft = vim.tbl_extend("force", opts.linters_by_ft or {}, {
        glsl = { "glslang" },
        vert = { "glslang" },
        frag = { "glslang" },
        comp = { "glslang" },
        geom = { "glslang" },
        tesc = { "glslang" },
        tese = { "glslang" },
      })

      opts.linters = opts.linters or {}
      opts.linters.glslang = {
        cmd = "glslangValidator",
        stdin = false,
        append_fname = true,
        args = {},
        stream = "stdout",
        ignore_exitcode = true,
        parser = require("lint.parser").from_pattern(
          "^([^:]+):%s*[^:]+:%s*(%d+):%s*(.*)$",
          { "severity", "lnum", "message" },
          {
            ["ERROR"] = vim.diagnostic.severity.ERROR,
            ["WARNING"] = vim.diagnostic.severity.WARN,
          },
          { source = "glslangValidator" }
        ),
      }
    end,
  },

  -- 4. Formatter (clang-format via conform.nvim)
  {
    "stevearc/conform.nvim",
    opts = {
      formatters_by_ft = {
        glsl = { "clang-format" },
        vert = { "clang-format" },
        frag = { "clang-format" },
        comp = { "clang-format" },
        geom = { "clang-format" },
        tesc = { "clang-format" },
        tese = { "clang-format" },
      },
    },
  },

  -- 5. Automatically install tools via Mason
  {
    "mason-org/mason.nvim",
    opts = {
      ensure_installed = {
        "clangd",
        "clang-format",
      },
    },
  },
}
