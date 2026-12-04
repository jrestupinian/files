return {
  {
    "neovim/nvim-lspconfig",
    opts = {
      servers = {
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
