# Neovim Configuration

Personal Neovim configuration built on `lazy.nvim` with a modular Lua layout.

## Layout

- `init.lua`: startup entrypoint
- `lua/custom/config/`: core editor config (`globals`, `options`, `keymaps`, `autocmds`, `lazy`)
- `lua/custom/plugins/`: plugin specs grouped by feature area
- `lua/custom/config/lsp/`: LSP keymaps and server definitions
- `lazy-lock.json`: plugin version lockfile

## Requirements

- Neovim `0.11+`
- Core tools: `git`, `make`, `ripgrep`, `fd`
- Optional but recommended: Nerd Font (`vim.g.have_nerd_font = 1` in `lua/custom/config/globals.lua`)

Language tools are installed through Mason where possible.

## Common Commands

- `:Lazy`: plugin management UI
- `:Mason`: language server/tool installer UI
- `:checkhealth`: environment diagnostics

## Formatting and LSP

- Formatting is handled by `conform.nvim` (`lua/custom/plugins/format.lua`)
- LSP is configured via `nvim-lspconfig` + Mason (`lua/custom/plugins/lsp.lua`)
- Server settings are defined in `lua/custom/config/lsp/servers.lua`

## Notes

- This repository tracks `lazy-lock.json` intentionally for reproducible plugin versions.
