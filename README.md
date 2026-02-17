# tree-sitter-rholang

Tree-sitter grammar and highlight queries for [Rholang](https://rholang.io), the process calculus language used by F1R3FLY / RChain.

## Neovim Setup

### Prerequisites

Neovim 0.9+ with [nvim-treesitter](https://github.com/nvim-treesitter/nvim-treesitter) installed.

### 1. Register the parser

Add this to your Neovim config (e.g. `~/.config/nvim/init.lua` or equivalent):

```lua
local parser_config = require('nvim-treesitter.parsers').get_parser_configs()

parser_config.rholang = {
  install_info = {
    url = '~/projects/tree-sitter-rholang', -- local path or GitHub URL
    files = { 'src/parser.c' },
    branch = 'main',
    generate_requires_npm = false,
    requires_generate_from_grammar = false,
  },
  filetype = 'rholang',
}
```

If you publish this repo, replace the `url` with:

```lua
url = 'https://github.com/a-k-l-sdao/tree-sitter-rholang',
```

### 2. Associate `.rho` files with the `rholang` filetype

```lua
vim.filetype.add({
  extension = {
    rho = 'rholang',
  },
})
```

### 3. Install the parser

```vim
:TSInstall rholang
```

Or from Lua:

```lua
require('nvim-treesitter.install').ensure_installed({ 'rholang' })
```

### 4. Copy highlight queries

Neovim needs the queries in its runtime path. The simplest way:

```bash
mkdir -p ~/.config/nvim/queries/rholang
cp ~/projects/tree-sitter-rholang/queries/highlights.scm ~/.config/nvim/queries/rholang/
```

Alternatively, add this repo as a Neovim plugin (via lazy.nvim, packer, etc.) and the `queries/` directory will be picked up automatically.

#### lazy.nvim example

```lua
{
  'a-k-l-sdao/tree-sitter-rholang',
  build = ':TSInstall rholang',
},
```

### 5. Enable highlighting

Ensure tree-sitter highlighting is enabled in your config:

```lua
require('nvim-treesitter.configs').setup({
  highlight = {
    enable = true,
  },
})
```

### Verify

Open any `.rho` file and run:

```vim
:InspectTree
```

You should see the Rholang parse tree. Syntax highlighting should be active.

## Highlight Groups

| Rholang construct | Highlight group |
|---|---|
| `new`, `in`, `contract`, `for`, `match`, `if`/`else`, `let`, `select` | `@keyword` |
| `bundle+`, `bundle-`, `bundle0`, `bundle` | `@keyword` |
| `and`, `or`, `not`, `matches` | `@keyword.operator` |
| `"string literals"` | `@string` |
| `` `rho:uri:literals` `` | `@string.special` |
| `42` (integers) | `@number` |
| `true`, `false` | `@boolean` |
| `Nil` | `@constant.builtin` |
| `Bool`, `Int`, `String`, `Uri`, `ByteArray`, `Set` | `@type.builtin` |
| contract names (`contract foo(...)`) | `@function` |
| method calls (`.method(...)`) | `@function.method` |
| names in `new` declarations | `@variable.parameter` |
| `_` (wildcard) | `@variable.builtin` |
| `!`, `!!`, `<-`, `+`, `==`, `\|`, `++`, etc. | `@operator` |
| `//` and `/* */` comments | `@comment` |

## CLI Usage

```bash
# Install tree-sitter CLI
npm install -g tree-sitter-cli

# Generate parser (if grammar.js changed)
tree-sitter generate

# Parse a file
tree-sitter parse contract.rho

# Highlight a file in the terminal
tree-sitter highlight contract.rho

# Run grammar tests
tree-sitter test
```

## Grammar Source

The grammar is defined in `grammar.js` and derived from the authoritative BNFC grammar at `rholang_mercury.cf` in the [F1R3FLY node](https://github.com/F1R3FLY-io/f1r3fly).

## License

MIT
