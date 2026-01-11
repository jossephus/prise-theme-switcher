# prise-theme-switcher

A plugin that provides multiple theme presets and allows cycling through them with a keybinding.

## Installation

```lua
-- In your ~/.config/prise/init.lua
ui.setup({
  plugins = {
    {
      "./examples/prise-theme-switcher",
      opts = {
        default_theme = "gruvbox",
        available_themes = {
          "gruvbox",
          "catppuccin_mocha",
          "tokyo_night",
          "dracula",
          "solarized_dark",
        },
        show_theme_name = true, -- Show current theme in status bar
      },
    },
  }
})
```

## Configuration Options

| Option | Type | Default | Description |
|--------|------|---------|-------------|
| `default_theme` | string | `"gruvbox"` | Theme to load on startup |
| `available_themes` | string[] | Predefined list | List of available theme names |
| `show_theme_name` | boolean | `true` | Show current theme in status bar |

## Usage

```lua
local theme_switcher = require("prise-theme-switcher")

-- Cycle to next theme and apply it
theme_switcher.cycle_next()

-- Cycle to previous theme and apply it
theme_switcher.cycle_prev()

-- Switch to next theme (without applying)
theme_switcher.next_theme()

-- Switch to previous theme (without applying)
theme_switcher.prev_theme()

-- Switch to specific theme
theme_switcher.set_theme("catppuccin_mocha")

-- Get current theme name
local current = theme_switcher.get_current_theme()

-- Get current theme colors table
local colors = theme_switcher.get_current_theme_colors()

-- Get formatted string for status bar
local formatted, color = theme_switcher.format()  -- " gruvbox ", "#458588"
```

## Available Themes

| Theme | Description |
|-------|-------------|
| `gruvbox` | Classic gruvbox dark theme |
| `catppuccin_mocha` | Catppuccin mocha variant |
| `tokyo_night` | Tokyo Night theme |
| `dracula` | Dracula theme |
| `solarized_dark` | Solarized dark |

## Key Commands

The plugin doesn't register keybinds automatically. Add them to your config:

```lua
keybinds = {
  ["<leader>tn"] = function()
    require("prise-theme-switcher").cycle_next()
  end,
  ["<leader>tp"] = function()
    require("prise-theme-switcher").cycle_prev()
  end,
}
```

## Example Output

The theme name appears in the status bar with accent color styling:

```
 gruvbox          (Shows current theme name in accent color)
```
