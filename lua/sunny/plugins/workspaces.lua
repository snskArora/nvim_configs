-- workspaces.nvim: VS Code-style multi-root workspaces
return {
  "snskArora/workspaces.nvim",
  commit = "72abd2eb1144098264d0ab39ebdfd24119565e16",
  dependencies = { "nvim-telescope/telescope.nvim" },
  lazy = false, -- startup workspace picker hooks VimEnter
  -- Plugin defaults otherwise: sessions in stdpath("data")/workspaces/, startup
  -- picker on, cwd follows the workspace root, keymaps as listed in KEYBINDINGS.md.
  opts = {},
}
