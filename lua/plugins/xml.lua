--- @type LazySpec
return {
  -- lspconfig
  {
    "neovim/nvim-lspconfig",
    --- @module "lspconfig"
    --- @type lspconfig.Config
    opts = {
      servers = {
        ---@type lspconfig.settings.lemminx
        lemminx = {
          settings = {
            xml = {
              server = {
                workDir = "~/.cache/lemminx",
              },
            },
          },
        },
      },
    },
  },
  {
    "mason-org/mason.nvim",
    opts = { ensure_installed = { "lemminx" } },
  },
}
