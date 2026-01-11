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

## Usage

```lua
local theme_switcher = require("prise-theme-switcher")

-- Switch to next theme
theme_switcher.next_theme()

-- Switch to previous theme
theme_switcher.prev_theme()

-- Switch to specific theme
theme_switcher.set_theme("catppuccin_mocha")

-- Get current theme name
local current = theme_switcher.get_current_theme()

-- Get formatted string for top_bar
local formatted = theme_switcher.format()  -- " gruvbox "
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
    require("prise-theme-switcher").next_theme()
  end,
  ["<leader>tp"] = function()
    require("prise-theme-switcher").prev_theme()
  end,
}
```

## Example Output

```
 gruvbox          (Shows current theme name)
```
