return {
  {
    "neovim/nvim-lspconfig",
    opts = {
      servers = {
        -- Markdown: keep the extra (rendering, preview) but don't run the LSP
        marksman = { enabled = false },
        -- Bicep: Mason's `bicep-lsp` wrapper runs `dotnet Bicep.LangServer.dll` (needs .NET 10 runtime)
        bicep = {
          cmd = { "bicep-lsp" },
        },
        -- PowerShell: point at the bundle Mason installed
        powershell_es = {
          bundle_path = vim.fn.stdpath("data") .. "/mason/packages/powershell-editor-services",
        },
      },
    },
  },
}
