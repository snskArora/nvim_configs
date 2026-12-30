-- instaling lazy as not all plugins are availible in packer and some plugind even disappeared installation steps from their docs

local lazypath = vim.fn.stdpath("data") .. "/lazy/lazy.nvim"
if not vim.loop.fs_stat(lazypath) then
  vim.fn.system({
    "git",
    "clone",
    "--filter=blob:none",
    "https://github.com/folke/lazy.nvim.git",
    lazypath,
  })
  vim.fn.system({ "git", "-C", lazypath, "checkout", "306a05526ada86a7b30af95c5cc81ffba93fef97" })
end
vim.opt.rtp:prepend(lazypath)

require("lazy").setup("sunny.plugins")

