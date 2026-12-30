# Wiki

## macOS setup

The `mac` branch targets Neovim 0.10.0. Homebrew installs the latest Neovim, so use the official 0.10.0 build instead.

1. Install the compiler, git and make: `xcode-select --install`
2. Install the tools: `brew install wget ripgrep fd node go rust python`
3. Install Neovim 0.10.0. On Intel, replace `arm64` with `x86_64`.

```sh
curl -LO https://github.com/neovim/neovim/releases/download/v0.10.0/nvim-macos-arm64.tar.gz
xattr -c nvim-macos-arm64.tar.gz
mkdir -p ~/.local/bin
tar xzf nvim-macos-arm64.tar.gz -C ~/.local
ln -s ~/.local/nvim-macos-arm64/bin/nvim ~/.local/bin/nvim
```

4. Make sure `~/.local/bin` is on your `PATH`.
5. Clone the branch: `git clone -b mac https://github.com/sunny-1651/nvim_configs ~/.config/nvim`
6. Copy `pycodestyle` to `~/.config/pycodestyle`.
7. Use a Nerd Font in the terminal.

If the Mac already has a Neovim setup with other plugin versions, run `:Lazy restore` or `:Lazy update` once to move them to the pins.

`powershell_es` also needs `pwsh`, and `puppet` needs Ruby.

### Option key

Harpoon uses `<A-1>` to `<A-0>`. macOS terminals type symbols for Option by default, so make Option act as Alt/Meta:

| Terminal | Setting |
| --- | --- |
| Terminal.app | Settings > Profiles > Keyboard > Use Option as Meta key |
| iTerm2 | Settings > Profiles > Keys > Left Option key: Esc+ |
| Ghostty | `macos-option-as-alt = true` |
| kitty | `macos_option_as_alt yes` |
| Alacritty | `option_as_alt = "Both"` under `[window]` |

### Ctrl+Space

`<C-Space>` triggers completion and treesitter selection. If it does nothing, turn off "Select the previous input source" in System Settings > Keyboard > Keyboard Shortcuts > Input Sources.

## Plugin pins

Every plugin has a `commit` in its spec. Plugins shared by several specs are pinned once, in `lua/sunny/plugins/init.lua`. `:Lazy update` does not move past a pin. The lazy.nvim commit is in both `lua/sunny/lazy.lua` and `plugins/init.lua`; change them together.

These are held back for 0.10.0:

| Plugin | Pinned | Why |
| --- | --- | --- |
| telescope.nvim | v0.1.9 | v0.2 needs 0.10.4, master needs 0.11 |
| nvim-treesitter | `master` branch | `main` needs 0.12 |
| gitsigns.nvim | v2.1.0 | newer commits need 0.12 |
| nvim-lspconfig | v2.3.0 | newer releases need 0.11 |
| mason-lspconfig.nvim | v1.32.0 | v2 needs 0.11 |
| mason.nvim | v1.11.0 | matches mason-lspconfig v1 |
| nvim-surround | v3.1.8 | v4 needs 0.12 |

## LSP on 0.10.0

`vim.lsp.config` and `vim.lsp.enable` do not exist in 0.10, so servers use `require("lspconfig").<server>.setup()`. `lua_ls` and `ts_ls` are configured in `lsp.lua`. A handler in `lsp-mason.lua` starts every other server that Mason has installed.
