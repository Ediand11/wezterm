local wezterm = require("wezterm")
-- local sessionizer = require("lua.sessionizer")
local config = wezterm.config_builder()

-- appearance
config.font_dirs = { "~/Library/Fonts/" }
config.font = wezterm.font("JetBrainsMonoNL Nerd Font Mono")
config.font_size = 14
-- config.color_scheme = "rose-pine"
config.color_scheme = "Tokyo Night"
config.colors = {
	-- background = "#000", -- закомментировано: используем родной фон темы
	cursor_bg = "#9B96B5",
	cursor_fg = "#1a1a1e",
	cursor_border = "#9B96B5",
}
config.window_padding = {
	left = 18,
	right = 15,
	top = 20,
	bottom = 5,
}

config.max_fps = 120
config.animation_fps = 120
config.front_end = "WebGpu"
config.prefer_egl = true

-- config.enable_tab_bar = true
-- config.window_decorations = "RESIZE"
config.window_close_confirmation = "NeverPrompt"
config.automatically_reload_config = true
config.audible_bell = "Disabled"
config.adjust_window_size_when_changing_font_size = false
config.harfbuzz_features = { "calt=0" }

-- mapping ctrl a to leader similar to tmux prefix
config.leader = { key = "a", mods = "CTRL", timeout_milliseconds = 1000 }
config.keys = {
	-- {
	--     key = "f",
	--     mods = "CTRL",
	--     action = wezterm.action_callback(sessionizer.toggle)
	-- },
	-- Key bindings delete word
	{
		key = "LeftArrow",
		mods = "OPT",
		action = wezterm.action({ SendString = "\x1bb" }),
	},
	{
		key = "RightArrow",
		mods = "OPT",
		action = wezterm.action({ SendString = "\x1bf" }),
	},
	-- pane splits (как в iTerm2/macOS)
	{
		-- cmd+D — рядом, слева | справа
		key = "d",
		mods = "SUPER",
		action = wezterm.action.SplitHorizontal({ domain = "CurrentPaneDomain" }),
	},
	{
		-- cmd+shift+D — стопкой, сверху / снизу
		key = "d",
		mods = "SUPER|SHIFT",
		action = wezterm.action.SplitVertical({ domain = "CurrentPaneDomain" }),
	},
	-- навигация по панелям: cmd+option+стрелка
	{
		key = "LeftArrow",
		mods = "SUPER|OPT",
		action = wezterm.action.ActivatePaneDirection("Left"),
	},
	{
		key = "RightArrow",
		mods = "SUPER|OPT",
		action = wezterm.action.ActivatePaneDirection("Right"),
	},
	{
		key = "UpArrow",
		mods = "SUPER|OPT",
		action = wezterm.action.ActivatePaneDirection("Up"),
	},
	{
		key = "DownArrow",
		mods = "SUPER|OPT",
		action = wezterm.action.ActivatePaneDirection("Down"),
	},
	-- ресайз панелей: ctrl+option+стрелка
	{
		key = "LeftArrow",
		mods = "CTRL|OPT",
		action = wezterm.action.AdjustPaneSize({ "Left", 3 }),
	},
	{
		key = "RightArrow",
		mods = "CTRL|OPT",
		action = wezterm.action.AdjustPaneSize({ "Right", 3 }),
	},
	{
		key = "UpArrow",
		mods = "CTRL|OPT",
		action = wezterm.action.AdjustPaneSize({ "Up", 3 }),
	},
	{
		key = "DownArrow",
		mods = "CTRL|OPT",
		action = wezterm.action.AdjustPaneSize({ "Down", 3 }),
	},
	-- закрыть текущую панель: cmd+W
	{
		key = "w",
		mods = "SUPER",
		action = wezterm.action.CloseCurrentPane({ confirm = false }),
	},
	-- copy mode с vim-навигацией (встроенные дефолты WezTerm): cmd+[
	{
		key = "[",
		mods = "SUPER",
		action = wezterm.action.ActivateCopyMode,
	},
	-- перемещение текущего таба: cmd+shift+стрелки
	{
		key = "LeftArrow",
		mods = "SUPER|SHIFT",
		action = wezterm.action.MoveTabRelative(-1),
	},
	{
		key = "RightArrow",
		mods = "SUPER|SHIFT",
		action = wezterm.action.MoveTabRelative(1),
	},
	-- programming workspace with leader v
	{
		key = "v",
		mods = "LEADER",
		action = wezterm.action.SwitchToWorkspace({
			name = "main-cs",
			spawn = {
				cwd = "~/Desktop/main-cs",
				args = {
					"/opt/homebrew/bin/nvim",
					"~/Desktop/main-cs",
					"-c",
					'lua vim.api.nvim_set_current_dir("~/Desktop/main-cs")',
				},
			},
		}),
	},
}

return config
