return {
  {
    "mason-org/mason.nvim",
    opts = {
      ensure_installed = {
        "json-lsp",
        "lua-language-server",
        "pyright",
        "shellcheck",
        "vtsls",
      },
    },
  },
}
