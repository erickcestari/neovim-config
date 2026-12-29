# Neovim Config

Minimal Neovim setup with LSP, autocompletion, and fuzzy finding.

![screenshot](img/screenshot.png)

## Plugins

- **mini.pick** - fuzzy finder
- **oil.nvim** - file explorer
- **nvim-cmp** - autocompletion
- **nvim-lspconfig** + **mason** - LSP support
- **gitsigns.nvim** + **diffview.nvim** - VS Code-style git gutter and side-by-side diff
- **which-key.nvim** - shows available keys after a pause (e.g. after `<leader>`)
- **render-markdown.nvim** - renders markdown in the buffer
- **live-preview.nvim** - live markdown preview in the browser (images, scroll sync)
- **persistence.nvim** - `nvim` with no arguments restores the last session for that directory
- **indent-blankline.nvim** + **mini.indentscope** + **guess-indent.nvim** - VS Code-style indent guides (active block highlighted), spaced by each file's detected indent width
- **vim-tmux-navigator** - `<C-h/j/k/l>` across nvim splits and tmux panes

Theme: `colors/cestari-dark.lua`, a port of my VS Code theme Cestari Dark. `colors/solarized-light-plus.lua`, a port of VS Code's Solarized Light+, is still there: `:colorscheme solarized-light-plus`.

In Alacritty, Neovim switches the window to VS Code's font size and line height while it runs (`lua/config/alacritty.lua`).

## Keymaps

| Key | Action |
|-----|--------|
| `<leader>f` | Find files |
| `<leader>h` | Find help |
| `<leader>ls` | Search functions/structs in file |
| `<leader>lS` | Search functions/structs in project |
| `<leader>e` | Open file explorer |
| `<leader>w` | Save |
| `<leader>q` | Quit |
| `<leader>gd` | Toggle side-by-side diff of all changes |
| `<leader>gl` | Repo commit history (review commits) |
| `<leader>gh` | Git history of current file (or selected lines) |
| `]h` / `[h` | Next / previous hunk |
| `<leader>gp` | Preview hunk |
| `<leader>gs` / `<leader>gr` | Stage / reset hunk (or selection) |
| `<leader>gb` | Blame line |
| `<leader>p` | Toggle markdown rendering (markdown files) |
| `<leader>P` | Toggle browser preview (markdown files) |
