# Neovim configuration

## Guides

- [Terminal and Git workflow](docs/terminal-workflow.md): start with Herdr,
  use ToggleTerm and Gitu inside Neovim, and migrate gradually from tmux.

## LSP setup

This guide explains how Neovim's built-in LSP client works and how to set up
language servers for TypeScript, JavaScript, Python, Rust, and Scala.

## How LSP Works in Neovim (0.11+)

LSP (Language Server Protocol) is a standard that lets editors communicate with
**language servers** — separate programs that understand a specific language and
provide features like autocompletion, go-to-definition, diagnostics, and
refactoring.

The architecture is simple:

```
Neovim (client)  <--stdio-->  Language Server (separate process)
```

Neovim has a **built-in LSP client** (no plugins needed). You just need to:

1. **Install** the language server binary on your system
2. **Configure** it with `vim.lsp.config()` — tell Neovim how to start it
3. **Enable** it with `vim.lsp.enable()` — tell Neovim to use it

### Key Concepts

- **cmd**: The shell command to start the language server. Most servers
  communicate over stdio.
- **filetypes**: Which file types trigger this server (e.g., `"rust"` files
  start `rust-analyzer`).
- **root_markers**: Files that identify the project root (e.g., `Cargo.toml`
  for Rust). The LSP client uses this to set the working directory so the
  server understands your project structure.

## Step 1: Install Language Servers

Each language server is an independent program. You install them the same way
you install any CLI tool.

### TypeScript / JavaScript: `typescript-language-server`

```bash
npm install -g typescript-language-server typescript
```

This installs two things:
- `typescript` — the compiler that the server uses internally
- `typescript-language-server` — the LSP server that wraps it

Verify: `typescript-language-server --version`

### Python: `pyright`

```bash
# With npm (recommended)
npm install -g pyright

# Or with pip
pip install pyright

# Or with Nix
nix profile install nixpkgs#pyright
```

Verify: `pyright --version`

### Rust: `rust-analyzer`

```bash
# If you installed Rust via rustup:
rustup component add rust-analyzer

# Or with Homebrew:
brew install rust-analyzer

# Or with Nix:
nix profile install nixpkgs#rust-analyzer
```

Verify: `rust-analyzer --version`

### Scala: `metals`

```bash
# With Homebrew:
brew install metals

# Or with Coursier (Scala's package manager):
cs install metals

# Or with Nix:
nix profile install nixpkgs#metals
```

Verify: `metals --version`

## Step 2: Configure the Servers in Neovim

Create the file `after/plugin/lsp.lua` in your Neovim config directory. This
file tells Neovim how to start each language server.

See `after/plugin/lsp.lua` in this repository for the full configuration.

Each `vim.lsp.config()` call registers a server. The arguments are:

```lua
vim.lsp.config('server_name', {
    cmd = { 'command-to-run', '--flags' },   -- how to start the server
    filetypes = { 'filetype1', 'filetype2' }, -- when to start it
    root_markers = { 'marker-file' },         -- how to find the project root
})
```

Then `vim.lsp.enable()` activates them all.

## Step 3: Using LSP in Neovim

When a language server attaches, put the cursor on a symbol and use these keys
in Normal mode. Here, `<leader>` is Space.

| Key | Action |
| --- | --- |
| `<C-]>` | Jump to the definition of the symbol. |
| `grr` | Find references to the symbol. Use the quickfix list to browse multiple results. |
| `grn` | Rename the symbol. Enter the new name and review the edits across files. |
| `gri` | Find implementations of the symbol. |
| `gra` | Show available code actions. |
| `gO` | List symbols in the current file. |
| `K` | Show hover documentation. |

### Browse quickfix results

| Key or command | Action |
| --- | --- |
| `]q` | Jump to the next quickfix entry. |
| `[q` | Jump to the previous quickfix entry. |
| `<leader>q` | Close the quickfix window. |
| `:copen` | Reopen the quickfix window. |

### Find files and review changes

| Key | Action |
| --- | --- |
| `<leader>pf` | Find files by name with Telescope. |
| `<C-p>` | Find Git-tracked files by name with Telescope. |
| `<leader>gd` | Open CodeDiff to review uncommitted changes. |
| `gd` | Use Vim's local declaration search in the current file. |

Diagnostics (errors/warnings) appear inline automatically.

### Switch between a PR diff and source

| Key | Action |
| --- | --- |
| `gf` in a normal buffer | Open the file whose path is under the cursor. |
| `gf` in a CodeDiff pane | Open that file from disk in the previous tab at the current line. |
| `gt` / `gT` | Switch to the next or previous tab. |
| `1gt` / `2gt` | Switch directly to tab 1 or 2. |

Check out the PR branch before opening the review with `<leader>pr`.
From the PR side of the diff, press `gf` to open the checked-out source file.
Use the LSP in that buffer and press `gt` to return to the diff tab.

## Step 4: Verify It Works

1. Open a project file (e.g., a `.rs` file inside a Cargo project)
2. Run `:checkhealth lsp` to verify the server attached
3. Try `K` on a symbol to see hover docs
4. Try `<C-]>` on a symbol to jump to its definition

## Troubleshooting

- **Server not starting?** Make sure the binary is on your `$PATH`. Run the
  `cmd` manually in your terminal to verify.
- **No diagnostics?** Check `:LspLog` for errors. The server may not have
  found the project root — ensure your `root_markers` file exists.
- **`:checkhealth lsp`** — always start here. It shows which servers are
  attached and any errors.

## Adding a New Language Server in the Future

1. Find the server for your language (see https://langserver.org or
   https://microsoft.github.io/language-server-protocol/implementors/servers/)
2. Install the binary
3. Add a `vim.lsp.config()` block with `cmd`, `filetypes`, and `root_markers`
4. Add the name to `vim.lsp.enable()`
5. Open a file and run `:checkhealth lsp`
