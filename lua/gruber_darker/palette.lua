-- Palette for the "gruber_darker" colorscheme.
--
-- Code syntax stays strictly in the classic Gruber Darker palette:
--   * Canvas & neutrals (#181818 bg, #e4e4e4 fg) carry variables, parameters,
--     members, calls, operators, and punctuation.
--   * Gruber Darker syntax accents:
--       - Yellow  (#ffdd33): keywords, control flow, booleans, builtins
--       - Green   (#73c936): strings, characters, doc comments
--       - Brown   (#cc8c3c): comments
--       - Niagara (#96a6c8): function & method definitions, constructors
--       - Quartz  (#95a99f): types, constants, preprocessor, macros
--       - Wisteria(#9e95c7): numbers, floats, escapes, special tokens
--
-- Diagnostics / virtual text and git / diff / Neogit highlights use clean
-- semantic RGB colors (Red, Green, Blue, plus Cyan/Yellow/Purple/Orange).

local base = {
	black = "#000000",
	bg_m1 = "#101010",
	bg = "#181818",
	bg_elevated = "#1e1e1e",
	bg_float = "#222222",
	bg_1 = "#282828",
	bg_2 = "#453d41",
	bg_3 = "#484848",
	bg_4 = "#52494e",
	muted = "#8c8c8c",
	disabled = "#686868",
	fg_dim = "#b8b8b8",
	fg = "#e4e4e4",
	fg_1 = "#f4f4ff",
	fg_2 = "#f5f5f5",
	white = "#ffffff",
}

local gruber = {
	red_m1 = "#c73c3f",
	red = "#f43841",
	red_1 = "#ff4f58",
	green = "#73c936",
	yellow = "#ffdd33",
	brown = "#cc8c3c",
	quartz = "#95a99f",
	niagara_m2 = "#303540",
	niagara_m1 = "#565f73",
	niagara = "#96a6c8",
	wisteria = "#9e95c7",
}

-- Clean RGB semantic colors for virtual text, diagnostics, and git UI.
local rgb = {
	red = "#ff5555",
	green = "#5fd75f",
	blue = "#5fafff",
	yellow = "#ffd75f",
	cyan = "#5fd7d7",
	purple = "#c792ea",
	orange = "#ff9f55",
	magenta = "#ff79c6",
}

return {
	base = base,
	gruber = gruber,
	rgb = rgb,
	ui = {
		background = base.bg,
		elevated_background = base.bg_elevated,
		float_background = base.bg_float,
		active_line_background = "#222222",
		highlighted_line_background = base.bg_elevated,
		element_background = base.bg,
		element_hover = base.bg_1,
		element_selected = base.bg_2,
		element_disabled = base.bg_elevated,
		text = base.fg,
		text_bright = base.fg_1,
		text_muted = base.muted,
		text_disabled = base.disabled,
		hidden = base.bg_4,
		invisible = "#383838",
		border = base.bg_2,
		border_disabled = base.bg_1,
		border_focused = base.bg_4,
		border_variant = base.bg_1,
		line_number = base.bg_4,
		active_line_number = gruber.yellow,
		gutter_background = base.bg,
		indent_guide = "#242424",
		indent_guide_active = "#3e3a3c",
		wrap_guide = "#202020",
		status_bar_background = base.bg_elevated,
		tab_bar_background = "#141414",
		tab_active_background = base.bg,
		selection = base.bg_2,
		search_match = gruber.yellow,
		search_active = gruber.brown,
		document_highlight_read = "#262626",
		document_highlight_write = "#333032",
		cursor = gruber.yellow,
		scrollbar_thumb = base.bg_3,
		-- RGB diagnostic / status colors
		error = rgb.red,
		error_background = "#2e1416",
		warning = rgb.yellow,
		warning_background = "#2b2512",
		info = rgb.blue,
		info_background = "#142233",
		hint = rgb.cyan,
		hint_background = "#122929",
		conflict = rgb.orange,
		success = rgb.green,
		modified = rgb.blue,
		deleted = rgb.red,
	},
	syntax = {
		-- Neutrals (everyday identifiers, calls, operators, punctuation)
		comment = gruber.brown,
		comment_documentation = gruber.green,
		variable = base.fg,
		variable_builtin = gruber.yellow,
		variable_member = base.fg,
		variable_parameter = base.fg,
		namespace = base.fg,
		property = base.fg,
		operator = base.fg,
		punctuation = base.fg_dim,
		punctuation_bracket = base.fg_dim,
		punctuation_delimiter = base.fg_dim,
		punctuation_special = gruber.brown,

		-- Gruber Darker syntax accents
		-- 1. Yellow: keywords, control flow, booleans, builtins
		keyword = gruber.yellow,
		label = gruber.yellow,
		boolean = gruber.yellow,
		function_builtin = gruber.yellow,
		constant_builtin = gruber.yellow,

		-- 2. Niagara: function & method definitions, constructors (calls stay neutral)
		["function"] = gruber.niagara,
		function_call = base.fg,
		method = gruber.niagara,
		method_call = base.fg,
		constructor = gruber.niagara,
		tag = gruber.yellow,
		link_text = gruber.niagara,
		link_uri = gruber.niagara,
		title = gruber.quartz,

		-- 3. Quartz: types, constants, preprocessor, macros
		type = gruber.quartz,
		type_builtin = gruber.quartz,
		enum = gruber.quartz,
		constant = gruber.quartz,
		variant = gruber.quartz,
		preproc = gruber.quartz,
		attribute = gruber.quartz,
		decorator = gruber.quartz,

		-- 4. Green: strings & characters
		string = gruber.green,
		string_regex = gruber.wisteria,
		character = gruber.green,
		text_literal = gruber.green,

		-- 5. Wisteria: numbers, floats, escapes, special tokens
		number = gruber.wisteria,
		string_escape = gruber.wisteria,
		string_special = gruber.wisteria,
		special = gruber.yellow,
	},
	diff = {
		add = "#142918",
		change = "#142233",
		delete = "#2e1416",
		text = "#1f3a5c",
		add_inline = "#214729",
		delete_inline = "#522125",
		added = rgb.green,
		changed = rgb.blue,
		deleted = rgb.red,
	},
	neogit = {
		green = rgb.green,
		blue = rgb.blue,
		cyan = rgb.cyan,
		purple = rgb.purple,
		magenta = rgb.magenta,
		orange = rgb.orange,
		yellow = rgb.yellow,
		red = rgb.red,
	},
	terminal = {
		black = base.bg_1,
		red = rgb.red,
		green = rgb.green,
		yellow = gruber.yellow,
		blue = rgb.blue,
		magenta = gruber.wisteria,
		cyan = rgb.cyan,
		white = base.fg,
		bright_black = base.bg_4,
		bright_red = gruber.red_1,
		bright_green = gruber.green,
		bright_yellow = rgb.yellow,
		bright_blue = gruber.niagara,
		bright_magenta = rgb.purple,
		bright_cyan = rgb.cyan,
		bright_white = base.white,
	},
}
