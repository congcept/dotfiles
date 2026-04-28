# Neovim Config AGENTS.md

## Location
- Config: `~/.dotfiles/nvim/.config/nvim/` (symlinked from `~/.config/nvim`)

## Key Files
- `init.lua` — entry point, bootstraps lazy.nvim
- `lua/config/lazy.lua` — lazy.nvim setup
- `lazyvim.json` — LazyVim extras (27+ languages + tools)
- `lua/plugins/*.lua` — custom plugin overrides
- `lazy-lock.json` — pinned plugin commits

## Verified Working Commands
```bash
# Sync plugins
nvim --headless "+Lazy! sync" +qa

# Check all configs load (no output = success)
nvim --headless "+Lazy" +qa
nvim --headless "+luafile lua/config/options.lua" +qa
nvim --headless "+luafile lua/config/keymaps.lua" +qa
nvim --headless "+luafile lua/config/autocmds.lua" +qa
```

## Important Conventions
- Options, keymaps, autocmds go in `lua/config/` (auto-loaded by LazyVim)
- Plugin overrides in `lua/plugins/`
- Use `vim.opt` shorthand, not `vim.opt.local` unless buffer-specific
- LazyVim extras added via `lazyvim.json`, not manual plugin specs
- Disable plugin with `optional = true` in its spec, not by deleting

## LazyVim Extras Installed
- Languages: angular, clangd, cmake, dart, docker, dotnet, go, java, json, kotlin, markdown, python, r, ruby, rust, sql, svelte, tailwind, toml, typescript, vue, yaml, zig
- Tools: git, biome (typescript), project, dot, mini-hipatterns
- Editor: telescope, aerial, navic, neo-tree, inc-rename, mini-move
- UI: treesitter-context, indent-blankline
- Coding: yanky, mini-surround
- Debug: dap.core
- Test: test.core
- AI: claudecode

## Common Pitfalls
- `opt.breakindentopt` with invalid string causes startup error — use `""` or valid values only
- Use `vim.fn.bufname`, not `vim.fn bufname`
- Valid autocmd events only: `BufReadPost`, `BufWritePre`, etc. — not `BufAfter` or custom
- After adding extras to `lazyvim.json`, run `:Lazy! sync` to install

## Adding New Plugins
1. For LazyVim extras: add to `lazyvim.json` → `:Lazy! sync`
2. For custom plugins: create `lua/plugins/<name>.lua` with lazy.nvim spec
3. Test with `nvim --headless "+Lazy" +qa`