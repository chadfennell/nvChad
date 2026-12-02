# NvChad Configuration Overrides

## Theme

- **tokyonight** (changed from default `onedark`)

## Plugins

### Completion
- **blink.cmp** — with `hex-cmp` provider for Elixir hex package completions; auto-show disabled (manual trigger only via `<C-Space>`)

### Git
- **lazygit.nvim** — in-editor LazyGit (`<leader>lg`)
- **diffview.nvim** — tabbed diff of working tree / revisions and file history (`<leader>gv`, `<leader>gf`, `<leader>gF`)

### Search & Replace
- **grug-far.nvim** — project-wide search and replace (`<leader>gh`)

### Elixir
- **elixir-tools.nvim** — NextLS + ElixirLS with pipe refactoring and macro expansion
  - `<space>fp` — convert from pipe
  - `<space>tp` — convert to pipe
  - `<space>em` (visual) — expand macro
  - Dialyzer and test lenses disabled

### Treesitter
- **nvim-treesitter** — Elixir, HEEx, Go, gomod, and gowork parsers ensured
- **mini.ai** — function and parameter text objects (`af`/`if`, `ap`/`ip`)

### Movement
- **vim-move** — move lines/blocks with `Alt-j`/`Alt-k`

### Go
- **nvim-dap-go** — debug Go tests
- **gopher.nvim** — Go utilities (struct tag helpers)

## Formatting (conform.nvim)

- **Format on save** enabled via `BufWritePre` event (500ms timeout, LSP fallback)
- **Lua** — `stylua`
- **Elixir / HEEx / EElixir** — `mix format` (stdin)
- **Go** — `gofumpt`, `goimports_reviser` (with `-rm-unused`), `golines` (max 120 chars)
- `formatexpr` set to conform for `gq` operator

## LSP

- Servers enabled: `html`, `cssls`, `gopls`
- **Go** — `gopls` with:
  - Auto-import completion
  - Placeholder suggestions
  - Unused parameter analysis
- Elixir handled by elixir-tools (NextLS + ElixirLS)

## Clipboard

- **OSC 52** clipboard provider for remote/SSH clipboard support (both `+` and `*` registers)

## Custom Keymaps

| Key | Mode | Action |
|-----|------|--------|
| `;` | normal | repeat `f`/`F`/`t`/`T` (restored from NvChad's `:` override) |
| `jk` | insert | escape |
| `j` / `k` | visual | move selected lines down/up |
| `<C-d>` | normal | half-page down and center |
| `<C-u>` | normal | half-page up and center |
| `<leader>w` | normal | save file |
| `<leader>fs` | normal | find document symbols (LSP) |
| `<leader>fo` | normal | find recent files |
| `<leader>lg` | normal | open LazyGit |
| `<leader>gh` | normal | open GrugFar |
| `<leader>gd` | normal | git diff buffer (toggle) |
| `<leader>gp` | normal | git preview hunk |
| `<leader>gu` | normal | git unstage hunk |
| `<leader>gb` | normal | git blame line (full commit, scrollable float — `q`/`Esc` to close) |
| `<leader>go` | normal | git show revision (read-only, prompts for revision) |
| `<leader>gv` | normal | Diffview open/close (toggle) |
| `<leader>gf` | normal | Diffview history of current file |
| `<leader>gF` | normal | Diffview history of branch |
| `<leader>db` | normal | toggle breakpoint (DAP) |
| `<leader>dus` | normal | open DAP scopes sidebar |
| `<leader>dgt` | normal | debug Go test |
| `<leader>dgl` | normal | debug last Go test |
| `<leader>gsj` | normal | add JSON struct tags |
| `<leader>gsy` | normal | add YAML struct tags |
| `<space>fp` | normal | ElixirFromPipe |
| `<space>tp` | normal | ElixirToPipe |
| `<space>em` | visual | ElixirExpandMacro |
| `Alt-j` / `Alt-k` | normal/visual | move line/block (vim-move) |

## Keyboard (Keychron)

- Second layer: `Fn + f` = `ESC`

## Options

- `vim.opt.number = true` — line numbers enabled
