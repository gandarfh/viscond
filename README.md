# Viscond

An elegant and modern theme for Neovim, in dark and light variants, with matching terminal colors for Ghostty and Rex.

## Features

- Carefully chosen color palette to reduce eye strain
- Dark and light variants that follow `'background'`
- Flexible configuration with transparency and italic options
- Support for Treesitter, LSP semantic tokens, diagnostics and popular plugins
- Terminal themes generated from the same palette

Requires Neovim 0.9+ (0.10+ recommended).

## Installation

### Lazy.nvim

```lua
{
  "gandarfh/viscond",
  lazy = false,
  priority = 1000,
  config = function()
    vim.cmd.colorscheme("viscond")
  end,
}
```

### vim-plug

```vim
Plug 'gandarfh/viscond'
```

## Usage

| Command                    | Variant                                   |
| -------------------------- | ----------------------------------------- |
| `:colorscheme viscond`       | Follows `'background'` (dark or light)  |
| `:colorscheme viscond-dark`  | Always dark                             |
| `:colorscheme viscond-light` | Always light                            |

Neovim 0.10+ detects the terminal background on its own, so with `viscond` the
editor switches together with the terminal when it changes between light and
dark (for example Ghostty or Rex following the system appearance).

## Configuration

Call `setup` before applying the colorscheme. All options are optional:

```lua
require("viscond").setup({
  transparent = false,     -- no background on normal windows
  terminal_colors = true,  -- set vim.g.terminal_color_0..15 for :terminal
  italic = {
    comments = true,
    keywords = false,
    functions = false,
    variables = false,
  },
})

vim.cmd.colorscheme("viscond")
```

The older `vim.g.transparent_background`, `vim.g.italic_comments`,
`vim.g.italic_keywords`, `vim.g.italic_function` and `vim.g.italic_variables`
globals still work; `setup` takes precedence over them.

## Supported Plugins

- **LSP**: diagnostics, references, inlay hints, code lens, semantic tokens
- **Treesitter** (`@` captures) and **nvim-treesitter-context**
- **blink.cmp** and **nvim-cmp**
- **gitsigns.nvim** (signs, blame, inline word diff)
- **nvim-dap** and **nvim-dap-ui**
- **telescope.nvim**
- **nvim-tree.lua**
- **diffview.nvim**
- **which-key.nvim**
- **indent-blankline.nvim** (v3)
- **nvim-notify**
- **sidekick.nvim**
- **dashboard-nvim**
- **barbar.nvim**
- **nvim-bqf**, **lir.nvim**, **vim-bookmarks**, **quick-scope**, **sniprun**

## Terminal Themes

`extras/ghostty/` has Ghostty theme files for both variants. They are generated
from `lua/viscond/palette.lua`; after changing the palette, regenerate them:

```sh
nvim -l extras/generate.lua
```

### Ghostty

Copy the files to Ghostty's themes directory:

```sh
mkdir -p ~/.config/ghostty/themes
cp extras/ghostty/viscond extras/ghostty/viscond-light ~/.config/ghostty/themes/
```

and in `~/.config/ghostty/config`, pick one per system appearance:

```
theme = light:viscond-light,dark:viscond
```

### Rex

Rex reads Ghostty theme files. Run **Import Theme File** from the command
palette for each file in `extras/ghostty/`, then choose `viscond` as the
**Dark Theme** and `viscond-light` as the **Light Theme** in settings. Leave
**Force Theme Palette for Text** off, or Neovim's true colors get remapped to
the nearest terminal color.

## Color Palette

### Syntax

| Role                               | Dark                                                                | Light                                                               |
| ---------------------------------- | ------------------------------------------------------------------- | ------------------------------------------------------------------- |
| Text                               | ![#abb2bf](https://placehold.co/16x16/abb2bf/abb2bf) `#abb2bf`      | ![#37352f](https://placehold.co/16x16/37352f/37352f) `#37352f`      |
| Background                         | ![#090909](https://placehold.co/16x16/090909/090909) `#090909`      | ![#ede9e3](https://placehold.co/16x16/ede9e3/ede9e3) `#ede9e3`      |
| Keywords, booleans                 | ![#709aed](https://placehold.co/16x16/709aed/709aed) `#709aed`      | ![#3a6bc5](https://placehold.co/16x16/3a6bc5/3a6bc5) `#3a6bc5`      |
| Control flow (return, import, loops) | ![#e06c75](https://placehold.co/16x16/e06c75/e06c75) `#e06c75`    | ![#c04050](https://placehold.co/16x16/c04050/c04050) `#c04050`      |
| Functions                          | ![#e5c07b](https://placehold.co/16x16/e5c07b/e5c07b) `#e5c07b`      | ![#8a7020](https://placehold.co/16x16/8a7020/8a7020) `#8a7020`      |
| Strings                            | ![#f8f1d2](https://placehold.co/16x16/f8f1d2/f8f1d2) `#f8f1d2`      | ![#5a5030](https://placehold.co/16x16/5a5030/5a5030) `#5a5030`      |
| Numbers                            | ![#b5cea8](https://placehold.co/16x16/b5cea8/b5cea8) `#b5cea8`      | ![#5a7a18](https://placehold.co/16x16/5a7a18/5a7a18) `#5a7a18`      |
| Constants                          | ![#4fc1ff](https://placehold.co/16x16/4fc1ff/4fc1ff) `#4fc1ff`      | ![#0070c0](https://placehold.co/16x16/0070c0/0070c0) `#0070c0`      |
| Types, modules                     | ![#56b6c2](https://placehold.co/16x16/56b6c2/56b6c2) `#56b6c2`      | ![#2a8a8a](https://placehold.co/16x16/2a8a8a/2a8a8a) `#2a8a8a`      |
| Properties, parameters             | ![#9cdcfe](https://placehold.co/16x16/9cdcfe/9cdcfe) `#9cdcfe`      | ![#1a6090](https://placehold.co/16x16/1a6090/1a6090) `#1a6090`      |
| Comments                           | ![#808080](https://placehold.co/16x16/808080/808080) `#808080`      | ![#756f63](https://placehold.co/16x16/756f63/756f63) `#756f63`      |

### Diagnostics

| Level       | Dark                                                           | Light                                                          |
| ----------- | -------------------------------------------------------------- | -------------------------------------------------------------- |
| Error       | ![#f44747](https://placehold.co/16x16/f44747/f44747) `#f44747` | ![#d03030](https://placehold.co/16x16/d03030/d03030) `#d03030` |
| Warning     | ![#ff8800](https://placehold.co/16x16/ff8800/ff8800) `#ff8800` | ![#c07000](https://placehold.co/16x16/c07000/c07000) `#c07000` |
| Information | ![#ffcc66](https://placehold.co/16x16/ffcc66/ffcc66) `#ffcc66` | ![#a08020](https://placehold.co/16x16/a08020/a08020) `#a08020` |
| Hint        | ![#4fc1ff](https://placehold.co/16x16/4fc1ff/4fc1ff) `#4fc1ff` | ![#0070c0](https://placehold.co/16x16/0070c0/0070c0) `#0070c0` |
