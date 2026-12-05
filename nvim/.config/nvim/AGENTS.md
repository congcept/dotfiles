# Neovim Config AGENTS.md

## Location
- Config: `~/.dotfiles/nvim/.config/nvim/` (symlinked from `~/.config/nvim`)

## Key Files
- `init.lua` — entry point, bootstraps lazy.nvim
- `lua/config/lazy.lua` — lazy.nvim setup
- `lazyvim.json` — LazyVim extras (JSON, Tailwind, TypeScript, Biome)
- `lua/config/{options,keymaps,autocmds}.lua` — minimal user overrides on top of LazyVim defaults
- `lua/plugins/*.lua` — custom plugin overrides (`colorscheme.lua`, `lsp.lua`)
- `lazy-lock.json` — pinned plugin commits

## Verified Working Commands
```bash
# Clean removed plugins and sync
nvim --headless "+Lazy! clean" "+Lazy! sync" +qa

# Check config loads cleanly
nvim --headless "+Lazy" +qa
```

## Important Conventions
- Rely on LazyVim's built-in defaults (`snacks.nvim`, `vtsls`, built-in autocmds/keymaps) instead of duplicating them
- Add LazyVim extras via `lazyvim.json`, then run `:Lazy! sync`
- Disable unused plugins with `enabled = false` (or `optional = true` for overrides)
