return {
  "kylechui/nvim-surround",
  commit = "1098d7b3c34adcfa7feb3289ee434529abd4afd1", -- v3.1.8, v4 needs nvim 0.12
  event = "VeryLazy",
  config = function()
    require("nvim-surround").setup({})
  end
}

