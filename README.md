# warmup.nvim

A lightweight Neovim plugin for practicing and improving your Vim editing skills through short, interactive exercises.

`warmup.nvim` provides a collection of hands-on exercises covering motions, editing, text objects, search, visual block operations, macros, and more.

Instead of reading commands or watching tutorials, you practice directly inside a Neovim buffer and verify your results.

## Features

- Interactive editing exercises inside a real Neovim buffer.
- Covers essential Vim motions and editing operations.
- Includes text objects, search, visual block editing, macros, and repeated changes.
- Per-exercise timing and total session time.
- Simple Lua-based exercise definitions.
- No external dependencies.

## Requirements

- Neovim 0.10+

## Installation

### lazy.nvim

```lua
{
  "AlexLi89757/warmup.nvim",
  cmd = "Warmup",
}
```

### Manual installation

Clone the repository:

```sh
git clone https://github.com/AlexLi89757/warmup.nvim \
  ~/.local/share/nvim/site/pack/plugins/start/warmup.nvim
```

Restart Neovim.

## Usage

Start a practice session:

```vim
:Warmup
```

Follow the instructions displayed by the plugin and complete each exercise in the practice buffer.

## Exercises

Exercises are defined in:

```text
lua/warmup/exercises.lua
```

Each exercise is a Lua table:

```lua
{
  title = "Word Motion",
  instruction = "Move to the second word using w",
  lines = { "hello warmup plugin" },
  start = { 1, 0 },
  expect = { cursor = { 1, 6 } },
}
```

### Exercise fields

| Field | Description |
|---|---|
| `title` | Exercise name |
| `instruction` | Instructions shown to the user |
| `lines` | Initial buffer contents |
| `start` | Initial cursor position `{row, col}` |
| `expect.cursor` | Expected final cursor position |
| `expect.lines` | Expected final buffer contents |

You can add, remove, or modify exercises by editing `exercises.lua`.

### Exercise categories

The exercise collection currently covers:

- Basic Motions
- Editing
- Text Objects
- Search
- Multi-Cursor / Multi-Line Editing

## Project Structure

```text
warmup.nvim/
├── README.md
├── LICENSE
├── plugin/
│   └── warmup.lua
└── lua/
    └── warmup/
        ├── init.lua
        └── exercises.lua
```

## Contributing

Contributions are welcome!

You can contribute by:

- Adding useful and representative Vim exercises.
- Improving existing exercises.
- Reporting bugs or suggesting features.

Please keep exercises focused, practical, and non-redundant.

## License

This project is licensed under the MIT License. See [LICENSE](LICENSE) for detailsAlexLi89757
