# Neovim config

Leader key is `<Space>` (`vim.g.mapleader = " "`).

## Rules

- **Whenever a keymap/remap is created, changed, or removed, update the Keymaps table below in the same change.** It must stay in sync with the actual mappings defined in `lua/dgutsch/remap.lua` and `after/plugin/*.lua`.

## Keymaps

| Keymap        | Mode | Action                                          | File                          |
| ------------- | ---- | ----------------------------------------------- | ----------------------------- |
| `<leader>fj`  | n    | Format the current buffer as JSON via `jq`      | `lua/dgutsch/remap.lua`       |
| `<leader>pv`  | n    | Oil: open parent directory                      | `after/plugin/oil.lua`        |
| `-`           | n    | Oil: open parent directory                      | `after/plugin/oil.lua`        |
| `<leader>pd`  | n    | Oil: open parent directory in a floating window | `after/plugin/oil.lua`        |
| `<leader>pr`  | n    | CodeDiff: review a pull request by number (prompts) | `after/plugin/codediff.lua` |
| `<leader>gd`  | n    | CodeDiff: review uncommitted changes            | `after/plugin/codediff.lua`   |
| `<leader>gb`  | n    | CodeDiff: review branch against default branch  | `after/plugin/codediff.lua`   |
| `<leader>pf`  | n    | Telescope: find files                           | `after/plugin/telescope.lua`  |
| `<C-p>`       | n    | Telescope: find git-tracked files               | `after/plugin/telescope.lua`  |
| `<leader>ps`  | n    | Telescope: grep for a prompted string           | `after/plugin/telescope.lua`  |
| `<leader>a`   | n    | Harpoon: add current file to marks              | `after/plugin/harpoon.lua`    |
| `<C-e>`       | n    | Harpoon: toggle quick menu                      | `after/plugin/harpoon.lua`    |
| `<C-h>`       | n    | Harpoon: jump to marked file 1                  | `after/plugin/harpoon.lua`    |
| `<C-t>`       | n    | Harpoon: jump to marked file 2                  | `after/plugin/harpoon.lua`    |
| `<C-n>`       | n    | Harpoon: jump to marked file 3                  | `after/plugin/harpoon.lua`    |
| `<C-s>`       | n    | Harpoon: jump to marked file 4                  | `after/plugin/harpoon.lua`    |
| `<leader>e`   | n    | Neo-tree: toggle the sidebar file tree          | `after/plugin/neotree.lua`    |
| `<leader>gs`  | n    | Fugitive: open Git status                       | `after/plugin/fugative.lua`   |
| `<leader>gg`  | n    | Gitu: toggle project Git interface              | `after/plugin/toggleterm.lua` |
| `<C-\>`       | n    | Toggle shells; in a terminal, hide that terminal | `after/plugin/toggleterm.lua` |
| `<C-\>`       | t    | Hide the current ToggleTerm terminal            | `after/plugin/toggleterm.lua` |
| `<C-w>`       | t    | Leave ToggleTerm input and use a window command | `after/plugin/toggleterm.lua` |
| `<leader>tt`  | n    | Toggle project terminals                        | `after/plugin/toggleterm.lua` |
| `<leader>tn`  | n    | Create a project terminal                       | `after/plugin/toggleterm.lua` |
| `<leader>ts`  | n    | Select a shell terminal                         | `after/plugin/toggleterm.lua` |
| `<leader>u`   | n    | Toggle Undotree                                 | `after/plugin/undotree.lua`   |
| `<leader>mr`  | n    | Toggle in-buffer Markdown render for buffer     | `after/plugin/render-markdown.lua` |
| `ys`          | n    | nvim-surround: surround with motion (e.g. `ysiw)`) | `after/plugin/nvim-surround.lua` |
| `cs`          | n    | nvim-surround: change surrounding (e.g. `cs"'`) | `after/plugin/nvim-surround.lua` |
| `ds`          | n    | nvim-surround: delete surrounding (e.g. `ds(`)  | `after/plugin/nvim-surround.lua` |
| `S`           | v    | nvim-surround: surround visual selection        | `after/plugin/nvim-surround.lua` |
| `s`           | n, x | Hop: search, press Enter, then type a label    | `after/plugin/hop.lua`        |
| `<leader>s`   | n, x | Flash: search with live labels and repeat with `n`/`N` | `after/plugin/flash.lua` |
| `<leader>j`   | n, x | Hop: jump to a line (`:HopLine`)                | `after/plugin/hop.lua`        |
| `<leader>l`   | n, x | Hop: jump in the same column (`:HopVertical`)   | `after/plugin/hop.lua`        |
| `<C-space>`   | i    | blink.cmp: show / toggle documentation          | `after/plugin/blink-cmp.lua`  |
| `<C-e>`       | i    | blink.cmp: hide the completion menu             | `after/plugin/blink-cmp.lua`  |
| `<C-p>`       | i    | blink.cmp: select previous completion item      | `after/plugin/blink-cmp.lua`  |
| `<C-n>`       | i    | blink.cmp: select next completion item          | `after/plugin/blink-cmp.lua`  |
| `<Tab>`       | i    | blink.cmp: `super-tab` preset cycles completion | `after/plugin/blink-cmp.lua`  |

Note: `<C-e>`, `<C-n>`, and `<C-p>` are Harpoon/Telescope in normal mode and
blink.cmp in insert mode. Different modes, so they do not conflict.

## Two explorers, on purpose

- **oil** (`-`, `<leader>pv`) edits a single directory as a buffer. It cannot
  display a tree — that is a deliberate non-feature upstream.
- **neo-tree** (`<leader>e`) is the persistent sidebar with nested hierarchy.

`neotree.lua` sets `hijack_netrw_behavior = "disabled"` so oil keeps ownership of
directory buffers.

### Oil buffer-local overrides

Oil binds `<C-h>`, `<C-t>`, `<C-s>`, and `<C-p>` by default, which would shadow
Harpoon nav and Telescope git-files inside an oil buffer. Those four are disabled
and rebound in `after/plugin/oil.lua`:

| Keymap  | Action                        | Replaces oil default |
| ------- | ----------------------------- | -------------------- |
| `<C-x>` | Oil: open selection in hsplit | `<C-h>`              |
| `<C-v>` | Oil: open selection in vsplit | `<C-s>`              |
| `gt`    | Oil: open selection in a tab  | `<C-t>`              |
| `gp`    | Oil: preview selection        | `<C-p>`              |

All other oil defaults are unchanged (`<CR>` select, `-` parent, `_` cwd,
`g.` toggle hidden, `g?` help). `g?` lists the full set.
