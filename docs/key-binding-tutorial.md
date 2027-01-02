


## use text objects with i (inner) or a (around)
- ci( - change inside parenthesis
- ci" - change inside quotes
- ci{ - change inside braces
- di[ - dleete inside brackets
- ya) - yank around parenthesis (includes parens)

## text wrapping (nvim-surround)
- ysiw) - surround word with parenthesis
- ysiw" - surround word with quotes
- cs"' - change surround " to '
- ds( - delete surrounded parentehsis
- ya) - yank around parenthesis (includes parens)

## lsp built in commands

- `<C-]>` jumps to the definition when the LSP provides tag lookup.
- `gd` searches for a local declaration in the current file.
- `gD` searches for a declaration from the start of the current file.
- `grr` finds references. Use `]q` and `[q` to browse quickfix results.
- `<leader>q` closes the quickfix window. Use `:copen` to reopen it.
- `gri` finds implementations.
- `gO` lists document symbols.
- `K` shows hover documentation.
- `<C-s>` shows signature help in Insert mode.

### other useful lsp actions:
`grn` renames the symbol under the cursor.
gra - code actions
`:lua vim.diagnostic.open_float()` - show diagnostic popoup
]d / [d - Next/Previous diagnostic


## Navigation (jumplist)
### history
<C-o> - jump backwards (previous location)
<C-i> - jump forward
:jumps - show full jump history

### Hop
s or <leader>s search in buffer. press enter, then choose a label.
<leader>j Jump to start of a line. (:HopLine)
<leader>l jump to another line same column (:HopVertical)
## terminal insert mode (<C-\><C-p>), then use standard window resize commands
- <C-w>+ / <C-w)- = increase/decrease height
- <C-w>> / <C-w>< - increase/decrease width
- <C-w>= - equalize all splits
- :resize 20 or :res +5 - set or adjust height directly

The config already maps <C-w> in terminal mode to <C-\><C-n><C-w>, so you can skip the escape step — just type <C-w>+ directly from the terminal and it will work.

## fugative commands

## PR diff
- `<leader>gd` opens CodeDiff to review uncommitted changes.
- <leader>gds - PR diff --stat overview
- <leader>gdd - PR diff as one unified buffer
- <leader>gdt - PR difftool: side-by-side, file by file via quickfix
- <leader>gl - PR commit log (base..branch)

