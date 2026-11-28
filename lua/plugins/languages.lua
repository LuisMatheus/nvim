return {
  { "nvim-treesitter/nvim-treesitter", opts = { ensure_installed = { "xml", "go", "gomod", "elixir", "yaml", "json", "dockerfile", "terraform", "graphql" } } },
  { "neovim/nvim-lspconfig", opts = { servers = { graphql = {} } } },
  { "stevearc/conform.nvim", opts = { formatters_by_ft = { xml = { "xmllint" } }, formatters = { xmllint = { command = "xmllint", args = { "--format", "-" }, stdin = true } } } },
}
