return {
  {
    "stevearc/conform.nvim",
    main = "conform",
    opts = {
      formatters_by_ft = {
        lua = { "stylua" },
        python = { "isort", "black", "ruff" },
        rust = { "rustfmt", lsp_format = "fallback" },
        javascript = { "prettierd", "prettier", stop_after_first = true },
      },
    },
  },
}
