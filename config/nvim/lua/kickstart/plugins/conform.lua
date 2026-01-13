return {
  {
    "stevearc/conform.nvim",
    main = "conform",
    opts = {
      formatters_by_ft = {
        lua = { "stylua" },
        python = { "isort", "ruff" },
	yaml = { "prettier" },
	markdown = { "prettier" },
	json = { "prettier" },
	jsonc = { "prettier" },
	html = { "prettier" },
	css = { "prettier" },
	scss = { "prettier" },
	sh = { "shfmt" },

      },
    },
    format_on_save = {
        lsp_fallback = true,
        timeout_ms = 500,
    },
  },
}
