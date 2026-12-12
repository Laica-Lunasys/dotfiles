return {
  {
    "mason-org/mason.nvim",
    opts = function(_, opts)
      vim.list_extend(opts.ensure_installed, {
        -- Shell
        "bash-language-server",

        -- Web
        "css-lsp",
        "vue-language-server",

        -- "hadolint",
        "dockerfile-language-server",
        "docker-compose-language-service",

        -- TypeScript
        "eslint-lsp",
        "typescript-language-server",
        "biome",
        "oxfmt",
        "oxlint",

        -- XML
        "lemminx",
      })
    end,
  },
}
