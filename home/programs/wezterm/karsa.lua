local config = {}
local wezterm = require("wezterm")

config.font = wezterm.font("GeistMono Nerd Font")
config.enable_tab_bar = true
config.window_padding = {
	left = "0px",
	right = "0px",
	top = "0px",
	bottom = "0.25cell",
}
enable_scroll_bar = false
config.use_fancy_tab_bar = false
config.tab_bar_at_bottom = false
config.hide_tab_bar_if_only_one_tab = true
config.window_close_confirmation = 'NeverPrompt'

config.scrollback_lines = 10000

config.selection_word_boundary = " \t\n{}[]()\"'`,;:@"

config.enable_kitty_keyboard = true

return config
