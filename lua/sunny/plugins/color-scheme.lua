return {
  "EdenEast/nightfox.nvim",
  commit = "26b61b1f856ec37cae3cb64f5690adb955f246a1",
  priority = 1000, -- Ensure it loads first
  config = function()
    vim.cmd("colorscheme  carbonfox")
    vim.api.nvim_set_hl(0, "Normal", { bg = "none" })
    vim.api.nvim_set_hl(0, "NormalFloat", { bg = "none" })
  end,
}
