return {
  "williamboman/mason.nvim",
  commit = "fc98833b6da5de5a9c5b1446ac541577059555be", -- v1.11.0, pairs with mason-lspconfig v1
  dependencies = {
    { "williamboman/mason-lspconfig.nvim", commit = "1a31f824b9cd5bc6f342fc29e9a53b60d74af245" }, -- v1.32.0, v2 needs nvim 0.11
    { "WhoIsSethDaniel/mason-tool-installer.nvim", commit = "443f1ef8b5e6bf47045cb2217b6f748a223cf7dc" },
    { "mfussenegger/nvim-lint", commit = "99cbc3ca8a76845fca50e496be7212bebf907dd3" },
    { "mhartington/formatter.nvim", commit = "b9d7f853da1197b83b8edb4cc4952f7ad3a42e41" },
  },
  config = function()
    -- import mason
    local mason = require("mason")


    -- import mason-lspconfig
    local mason_lspconfig = require("mason-lspconfig")

    local mason_tool_installer = require("mason-tool-installer")

    -- enable mason and configure icons
    mason.setup({
      ui = {
        icons = {
          package_installed = "✓",
          package_pending = "➜",
          package_uninstalled = "✗",
        },
      },
    })

    mason_lspconfig.setup({
      -- list of servers for mason to install
      ensure_installed = {
        "azure_pipelines_ls",
        "bashls",
        "clangd",
        "cmake",
        "dockerls",
        "lua_ls",
        "helm_ls",
        "jsonls",
        -- "nginx_language_server", -- py3 version required >=3.8,<3.12
        "powershell_es",
        "puppet",
        -- "pylsp",
        "pyright",
        "sqlls",
        "terraformls",
        "gitlab_ci_ls",
        "yamlls",
        -- "toplo", -- Find out lang server entry, this is not it
        "ts_ls"
      },
      automatic_installation = true,
      handlers = {
        function(server)
          require("lspconfig")[server].setup({})
        end,
        -- configured in lsp.lua
        lua_ls = function() end,
        ts_ls = function() end,
      },
    })

    mason_tool_installer.setup({
      ensure_installed = {
        "prettier", -- prettier formatter
        "stylua", -- lua formatter
        "ruff",
      },
    })
  end,
}
