return {
  "nvim-telescope/telescope.nvim",
  commit = "84b9ba066d1860f7a586ce9cd732fd6c4f77d1d9", -- v0.1.9, newer needs nvim 0.10.4+
  dependencies = {
    "nvim-lua/plenary.nvim",
    { "nvim-telescope/telescope-fzf-native.nvim", commit = "b25b749b9db64d375d782094e2b9dce53ad53a40", build = "make" },
    "nvim-tree/nvim-web-devicons",
    { "folke/todo-comments.nvim", commit = "31e3c38ce9b29781e4422fc0322eb0a21f4e8668" },
    { "BurntSushi/ripgrep", commit = "82313cf95849bfe425109ad9506a52154879b1b1" },
    { "Sharkdp/fd", commit = "25461e5ce13dc12ff2a75993285a87e99b33db2d" },
  },
  config = function()
    local telescope = require("telescope")
    local actions = require("telescope.actions")
    local transform_mod = require("telescope.actions.mt").transform_mod
    -- local addon = require("sunny.telescope_addons") -- moved into workspaces.nvim

    -- per-filetype LSP symbol filter for <leader>rf / <leader>arf (see sunny/lsp_symbols.lua)
    local lsp_symbols = require("sunny.lsp_symbols")

    local trouble = require("trouble")
    local trouble_telescope = require("trouble.sources.telescope")

    require("git-worktree").setup()
    require("telescope").load_extension("git_worktree")

    -- or create your custom action
    local custom_actions = transform_mod({
      open_trouble_qflist = function(prompt_bufnr)
        trouble.toggle("quickfix")
      end,
    })

    telescope.setup({
      -- Commenting these keymaps in favour of tmux navs
      -- defaults = {
      --   path_display = { "smart" },
      --   mappings = {
      --     i = {
      --       ["<C-k>"] = actions.move_selection_previous, -- move to prev result
      --       ["<C-j>"] = actions.move_selection_next, -- move to next result
      --       ["<C-q>"] = actions.send_selected_to_qflist + custom_actions.open_trouble_qflist,
      --       ["<C-t>"] = trouble_telescope.open,
      --     },
      --   },
      -- },
      extensions = {
        fzf = {
          fuzzy = true, -- false will only do exact matching
          override_generic_sorter = true, -- override the generic sorter
          override_file_sorter = true, -- override the file sorter
          case_mode = "smart_case", -- or "ignore_case" or "respect_case"
          -- the default case_mode is "smart_case"
        },
      },
      pickers = {
        find_files = {
          hidden = true,
          -- needed to exclude some files & dirs from general search
          -- when not included or specified in .gitignore
          find_command = {
            "rg",
            "--files",
            "--hidden",
            "--glob=!**/.git/*",
            "--glob=!**/.idea/*",
            "--glob=!**/.vscode/*",
            "--glob=!**/build/*",
            "--glob=!**/dist/*",
            "--glob=!**/yarn.lock",
            "--glob=!**/package-lock.json",
          },
        },
      },
    })

    telescope.load_extension("fzf")

    -- set keymaps
    local keymap = vim.keymap -- for conciseness

    -- ff / fr / fs / feus / grep / gwt / gwa are now set by workspaces.nvim (plugins/workspaces.lua)
    -- keymap.set("n", "<leader>ff", "<cmd>Telescope find_files<cr>", { desc = "Fuzzy find files in cwd" })
    -- keymap.set("n", "<leader>fr", "<cmd>Telescope oldfiles<cr>", { desc = "Fuzzy find recent files" })
    -- keymap.set("n", "<leader>fs", function()
    --   addon.better_grep()
    -- end, { desc = "Telescope find in cwd with mods" })
    -- keymap.set("n", "<leader>feus", "<cmd>Telescope live_grep<cr>", { desc = "Find in cwd" })
    -- keymap.set("n", "<leader>grep", "<cmd>Telescope grep_string<cr>", { desc = "Find string under cursor in cwd" })
    keymap.set("n", "<leader>LB", "<cmd>Telescope buffers<cr>", { desc = "Show open buffers" })
    keymap.set("n", "<leader>rf", function()
      require("telescope.builtin").lsp_document_symbols(lsp_symbols.opts())
    end, { desc = "Show all buffer symbols (filtered per filetype)" })
    keymap.set("n", "<leader>arf", function()
      require("telescope.builtin").lsp_workspace_symbols(lsp_symbols.opts())
    end, { desc = "Show all workspace symbols (filtered per filetype)" })
    keymap.set("n", "<leader>frf", function()
      require("sunny.folder_symbols").open()
    end, { desc = "Live LSP symbols in one workspace folder" })
    -- keymap.set(
    --   "n",
    --   "<leader>gwt",
    --   "<cmd>lua require('telescope').extensions.git_worktree.git_worktrees()<cr>",
    --   { desc = "Show git worktrees" }
    -- )
    -- keymap.set(
    --   "n",
    --   "<leader>gwa",
    --   "<cmd>lua require('telescope').extensions.git_worktree.create_git_worktree()<cr>",
    --   { desc = "Create a git worktree" }
    -- )
  end,
}
