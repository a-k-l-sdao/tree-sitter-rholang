# tree-sitter-rholang

Tree-sitter grammar and highlight queries for [Rholang](https://rholang.io), the process calculus language used by F1R3FLY / RChain.

## Neovim Setup

### Neovim 0.12+ (vim.pack)

```lua
vim.pack.add({
    {
        src = "https://github.com/a-k-l-sdao/tree-sitter-rholang",
        build = "make",
    },
})
```

That's it. The plugin:
- Registers `.rho` files as `rholang` filetype
- Compiles `parser/rholang.so` via the build step
- Ships `queries/rholang/highlights.scm` on the runtimepath

### lazy.nvim

```lua
{
    "a-k-l-sdao/tree-sitter-rholang",
    build = "make",
}
```

### Manual / other plugin managers

```bash
git clone https://github.com/a-k-l-sdao/tree-sitter-rholang ~/.local/share/nvim/site/pack/plugins/start/tree-sitter-rholang
cd ~/.local/share/nvim/site/pack/plugins/start/tree-sitter-rholang
make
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
