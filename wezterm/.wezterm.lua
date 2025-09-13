-- Pull in the wezterm API
local wezterm = require("wezterm")

-- This will hold the configuration.
local config = wezterm.config_builder()

-- This is where you actually apply your config choices.

-- For example, changing the initial geometry for new windows:
config.initial_cols = 120
config.initial_rows = 28
config.default_cursor_style = "BlinkingBar"
config.animation_fps = 1

-- or, changing the font size and color scheme.
config.font = wezterm.font("Input Mono")
config.font_size = 16
config.color_scheme = "tokyonight_night"
config.enable_tab_bar = false
config.window_background_opacity = 1

config.default_prog = { "/usr/bin/zsh", "-l" }

-- Finally, return the configuration to wezterm:
return config
