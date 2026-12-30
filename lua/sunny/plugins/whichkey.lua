return {
  "folke/which-key.nvim",
  commit = "3aab2147e74890957785941f0c1ad87d0a44c15a",
  event = "VeryLazy",
  init = function()
    vim.o.timeout = true
    vim.o.timeoutlen = 500
  end,
  opts = {
    -- your configuration comes here
    -- or leave it empty to use the default settings
    -- refer to the configuration section below
  },
}
