# NvChad Configuration Overrides

## Theme

- **tokyonight** (changed from default `onedark`)

## Plugins

### Completion
- **blink.cmp** — with `hex-cmp` provider for Elixir hex package completions; auto-show disabled (manual trigger only via `<C-Space>`)

### Git
- **lazygit.nvim** — in-editor LazyGit (`<leader>lg`)

### Search & Replace
- **grug-far.nvim** — project-wide search and replace (`<leader>gh`)

### Elixir
- **elixir-tools.nvim** — NextLS + ElixirLS with pipe refactoring and macro expansion
  - `<space>fp` — convert from pipe
  - `<space>tp` — convert to pipe
  - `<space>em` (visual) — expand macro
  - Dialyzer and test lenses disabled

### Treesitter
- **nvim-treesitter** — Elixir and HEEx parsers ensured
- **nvim-treesitter-textobjects** — function and parameter text objects (`af`/`if`, `ap`/`ip`)

### Movement
- **vim-move** — move lines/blocks with `Alt-j`/`Alt-k`

## Formatting (conform.nvim)

- **Format on save** enabled via `BufWritePre` event (500ms timeout, LSP fallback)
- **Lua** — `stylua`
- **Elixir / HEEx / EElixir** — `mix format` (stdin)
- `formatexpr` set to conform for `gq` operator

## LSP

- Servers enabled: `html`, `cssls`
- Elixir handled by elixir-tools (NextLS + ElixirLS)

## Clipboard

- **OSC 52** clipboard provider for remote/SSH clipboard support (both `+` and `*` registers)

## Custom Keymaps

| Key | Mode | Action |
|-----|------|--------|
| `;` | normal | repeat `f`/`F`/`t`/`T` (restored from NvChad's `:` override) |
| `jk` | insert | escape |
| `j` / `k` | visual | move selected lines down/up |
| `<leader>lg` | normal | open LazyGit |
| `<leader>gh` | normal | open GrugFar |
| `<space>fp` | normal | ElixirFromPipe |
| `<space>tp` | normal | ElixirToPipe |
| `<space>em` | visual | ElixirExpandMacro |
| `Alt-j` / `Alt-k` | normal/visual | move line/block (vim-move) |

## Keyboard (Keychron)

- Second layer: `Fn + f` = `ESC`

## Options

- `vim.opt.number = true` — line numbers enabled
