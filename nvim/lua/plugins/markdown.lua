return {
  -- Markdown: no linter warnings (markdownlint-cli2 comes from the lang.markdown extra)
  {
    "mfussenegger/nvim-lint",
    opts = { linters_by_ft = { markdown = {} } },
  },
}
