# The Catster's Neovim Config
A neovim config geared towards editing Rust and C code, as well as LaTeX essays.

## Requirements
- Neovim **0.12+**
- `git`, `make`, a C compiler, `rg` (ripgrep); `fd` optional (faster file search)
- [`tree-sitter` CLI](https://github.com/tree-sitter/tree-sitter) 0.26+ to install parsers
  (`cargo install --locked tree-sitter-cli`)
- `node`/`npm` for the npm-based language servers (bashls, pyright, html, jsonls, docker)
- A Nerd Font

## Layout
```
init.lua                 version check, leader, loader
lua/thecatster/          options, autocmds, keymaps, lazy.nvim bootstrap
lua/plugins/             one file per area (lsp, completion, snacks, treesitter, ui, editor, lang, dap)
```

## Stack
| Area        | Plugin(s)                                                         |
|-------------|-------------------------------------------------------------------|
| Plugins     | lazy.nvim (everything lazy-loaded on keys/commands/events)        |
| LSP         | native `vim.lsp.config`/`vim.lsp.enable`, nvim-lspconfig, mason   |
| Completion  | blink.cmp + LuaSnip (+ friendly-snippets, latex snippets)         |
| Fuzzy find  | snacks.nvim picker (files, grep, frecency, LSP, todos, yanks…)    |
| Formatting  | conform.nvim (format on save, LSP fallback)                       |
| Rust        | rustaceanvim, crates.nvim                                         |
| Syntax      | nvim-treesitter (`main` branch) + built-in highlight/folds/indent |

## Key bindings (leader = `Space`)
Press `<Space>` and wait for which-key, or `<Space>fk` to fuzzy-search all keymaps.

- `f` find: `ff` files, `fs` grep, `fb` buffers, `fq` frecency, `fo` recent, `fr` resume,
  `fw` word, `f/` buffer lines, `fc` yank history, `ft` todos, `fe` explorer, `fh` help,
  `fk` keymaps, `fm` media files, `fd` DAP commands, `fx` diagnostics, `fg` git changes
- `c` LSP: `ca` action, `cn` rename, `cr` references, `cs`/`cS` symbols, `cd` diagnostic float,
  `c[`/`c]` next/prev diagnostic, `cx` Trouble, `cI` inlay hints, `cm` Mason, `cb` FeMaco
- `gd` `gD` `gi` `go` `gr` `K` `gs` `gl` `<F2>` `<F3>` `<F4>` as in lsp-zero
- `h` harpoon, `g` git, `o` obsidian, `d` debug, `u` undotree, `w` save
