---@class PriseThemeSwitcher
---A plugin that provides multiple theme presets and allows switching between them
local M = {}

local prise = require("prise")
local plugins = require("prise.plugins")

---@class ThemeConfig
---@field default_theme? string Default theme name
---@field available_themes? string[] List of available theme names
---@field show_theme_name? boolean Show current theme in status bar

---@type ThemeConfig
local config = {
    default_theme = "gruvbox",
    available_themes = {
        "gruvbox",
        "catppuccin_mocha",
        "tokyo_night",
        "dracula",
        "solarized_dark",
    },
    show_theme_name = true,
}

---Reference to user's config table for updates
---@type table?
local user_config = nil

---@type table<string, table> Theme definitions
local themes = {
    gruvbox = {
        -- Dark background like tmux
        mode_normal = "#2a7b2e",  -- Green
        mode_command = "#d65d0e", -- Orange
        bg1 = "#1d2021",          -- Very dark background
        bg2 = "#282828",          -- Dark background
        bg3 = "#3c3836",          -- Medium gray (for right side)
        bg4 = "#504945",          -- Lighter gray

        -- Text colors
        fg_bright = "#ebdbb2", -- Light cream (for time)
        fg_dim = "#928374",    -- Lighter gray than before
        fg_dark = "#1d2021",   -- Dark for contrast

        -- Accent colors
        accent = "#458588", -- Blue
        green = "#b8bb26",  -- Yellow-green
        yellow = "#fabd2f", -- Yellow
    },
    catppuccin_mocha = {
        -- Catppuccin Mocha
        mode_normal = "#89b4fa",
        mode_command = "#f38ba8",
        bg1 = "#11111b",
        bg2 = "#1e1e2e",
        bg3 = "#313244",
        bg4 = "#45475a",
        fg_bright = "#cdd6f4",
        fg_dim = "#bac2de",
        fg_dark = "#1e1e2e",
        accent = "#89b4fa",
        green = "#a6e3a1",
        yellow = "#f9e2af",
    },
    tokyo_night = {
        -- Tokyo Night
        mode_normal = "#7aa2f7",
        mode_command = "#f7768e",
        bg1 = "#1a1b26",
        bg2 = "#16161e",
        bg3 = "#2f3549",
        bg4 = "#444b6a",
        fg_bright = "#c0caf5",
        fg_dim = "#a9b1d6",
        fg_dark = "#16161e",
        accent = "#7aa2f7",
        green = "#9ece6a",
        yellow = "#e0af68",
    },
    dracula = {
        -- Dracula
        mode_normal = "#bd93f9",
        mode_command = "#ff5555",
        bg1 = "#282a36",
        bg2 = "#44475a",
        bg3 = "#6272a4",
        bg4 = "#50fa7b",
        fg_bright = "#f8f8f2",
        fg_dim = "#6272a4",
        fg_dark = "#282a36",
        accent = "#bd93f9",
        green = "#50fa7b",
        yellow = "#ffb86c",
    },
    solarized_dark = {
        -- Solarized Dark
        mode_normal = "#268bd2",
        mode_command = "#dc322f",
        bg1 = "#002b36",
        bg2 = "#073642",
        bg3 = "#586e75",
        bg4 = "#657b83",
        fg_bright = "#fdf6e3",
        fg_dim = "#93a1a1",
        fg_dark = "#002b36",
        accent = "#268bd2",
        green = "#859900",
        yellow = "#b58900",
    },
}

---Current theme index
local current_theme_index = 1

---Get current theme name
---@return string
function M.get_current_theme()
    return config.available_themes[current_theme_index] or config.default_theme
end

---Set theme by name
---@param theme_name string
function M.set_theme(theme_name)
    for i, theme in ipairs(config.available_themes) do
        if theme == theme_name then
            current_theme_index = i
            return true
        end
    end
    return false
end

---Switch to next theme
function M.next_theme()
    current_theme_index = current_theme_index + 1
    if current_theme_index > #config.available_themes then
        current_theme_index = 1
    end
end

---Switch to previous theme
function M.prev_theme()
    current_theme_index = current_theme_index - 1
    if current_theme_index < 1 then
        current_theme_index = #config.available_themes
    end
end

---Apply current theme to the tiling config
local function apply_theme()
    if user_config and user_config.theme then
        local new_colors = M.get_current_theme_colors()
        for key, value in pairs(new_colors) do
            user_config.theme[key] = value
        end
        prise.request_frame()
    end
end

---Cycle to next theme and apply it
function M.cycle_next()
    M.next_theme()
    apply_theme()
end

---Cycle to previous theme and apply it
function M.cycle_prev()
    M.prev_theme()
    apply_theme()
end

---Get current theme colors
---@return table
function M.get_current_theme_colors()
    local theme_name = M.get_current_theme()
    return themes[theme_name] or themes[config.default_theme]
end

---Format theme name for display
---@return string formatted, string? color
function M.format()
    if not config.show_theme_name then
        return "", nil
    end

    local theme_name = M.get_current_theme()
    local colors = M.get_current_theme_colors()

    return " " .. theme_name .. " ", colors.accent
end

---Setup the plugin
---@param opts ThemeConfig?
---@param cfg table? Reference to user's config table (for theme updates)
function M.setup(opts, cfg)
    user_config = cfg

    if opts then
        if opts.default_theme then
            config.default_theme = opts.default_theme
        end
        if opts.available_themes then
            config.available_themes = opts.available_themes
        end
        if opts.show_theme_name ~= nil then
            config.show_theme_name = opts.show_theme_name
        end
        if opts.keybinds ~= nil then
            config.keybinds = opts.keybinds
        end
    end

    -- Set initial theme
    M.set_theme(config.default_theme)

    -- Register hooks for status bar integration
    plugins.on("statusline_segments", function(ctx)
        local formatted, color = M.format()
        if formatted ~= "" then
            table.insert(ctx.segments, {
                text = formatted,
                style = { fg = color, bold = true },
            })
        end
    end)
end

return M
