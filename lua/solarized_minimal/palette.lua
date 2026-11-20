-- Palette for the "solarized_minimal" colorscheme.
--
-- Grounded in Solarized Osaka's deep ocean-teal base (#00141a), but stripped
-- of rainbow syntax noise:
--   * Neutrals carry everyday identifiers, parameters, members, calls,
--     punctuation, operators, and comments.
--   * Vivid Solarized accents each answer one high-signal question:
--       - Green   (#859900): keywords & control flow, diff additions
--       - Blue    (#2e94dc): function & method definitions, constructors
--       - Yellow  (#c49500): types, structs, interfaces, enums, warnings
--       - Cyan    (#2aa198): strings, characters, regexes
--       - Magenta (#d33682): numbers, booleans, constants, escapes, macros,
--                            errors & deletions (no red/orange tones)

local base = {
	base04 = "#00141a",
	base03_5 = "#001e26",
	base03 = "#002b36",
	base02 = "#073642",
	base02_bright = "#124856",
	base01 = "#586e75",
	base00 = "#6b8289",
	base0 = "#839496",
	base1 = "#a4b6b8",
	base1_bright = "#c5d3d3",
	base2 = "#eee8d5",
	base3 = "#fdf6e3",
}

local accent = {
	blue = "#2e94dc",
	cyan = "#2aa198",
	yellow = "#c49500",
	green = "#859900",
	magenta = "#d33682",
	violet = "#7b80d4",
}

return {
	base = base,
	accent = accent,
	ui = {
		background = base.base04,
		elevated_background = base.base03_5,
		float_background = base.base03,
		active_line_background = "#002029",
		highlighted_line_background = base.base03_5,
		element_background = base.base04,
		element_hover = base.base03,
		element_selected = base.base02,
		element_disabled = base.base03_5,
		text = base.base1,
		text_bright = base.base2,
		text_muted = base.base0,
		text_disabled = base.base01,
		hidden = base.base01,
		invisible = "#23424c",
		border = base.base02,
		border_disabled = "#04252e",
		border_focused = base.base01,
		border_variant = "#072e38",
		line_number = "#3f575e",
		active_line_number = base.base2,
		gutter_background = base.base04,
		indent_guide = "#06252e",
		indent_guide_active = "#184b59",
		wrap_guide = "#052028",
		status_bar_background = base.base03_5,
		tab_bar_background = "#001920",
		tab_active_background = base.base04,
		selection = "#0c3d4a",
		search_match = accent.yellow,
		search_active = accent.magenta,
		document_highlight_read = "#082e38",
		document_highlight_write = "#104250",
		cursor = base.base3,
		scrollbar_thumb = base.base02_bright,
		error = accent.magenta,
		error_background = "#2a1120",
		warning = accent.yellow,
		warning_background = "#29210a",
		info = accent.blue,
		info_background = "#0a2533",
		hint = accent.cyan,
		hint_background = "#082429",
		conflict = accent.magenta,
		success = accent.green,
		modified = accent.blue,
		deleted = accent.magenta,
	},
	syntax = {
		-- Neutrals (structure & everyday code)
		comment = base.base01,
		comment_documentation = "#6d848b",
		variable = base.base1,
		variable_builtin = base.base2,
		variable_member = base.base1,
		variable_parameter = "#96a9ab",
		namespace = base.base1,
		property = base.base1,
		operator = base.base00,
		punctuation = base.base00,
		punctuation_bracket = base.base00,
		punctuation_delimiter = base.base00,
		punctuation_special = accent.magenta,

		-- Vivid Solarized syntax accents
		-- 1. Green: keywords & control flow
		keyword = accent.green,
		label = accent.green,

		-- 2. Blue: definitions & entry points (calls stay calm neutral-bright)
		["function"] = accent.blue,
		function_call = base.base1_bright,
		function_builtin = accent.blue,
		method = accent.blue,
		method_call = base.base1_bright,
		constructor = accent.blue,
		tag = accent.blue,
		link_text = accent.blue,
		link_uri = accent.cyan,
		title = accent.blue,

		-- 3. Yellow: types
		type = accent.yellow,
		type_builtin = accent.yellow,
		enum = accent.yellow,

		-- 4. Cyan: string & character data
		string = accent.cyan,
		string_regex = accent.cyan,
		character = accent.cyan,
		text_literal = accent.cyan,

		-- 5. Magenta: constants, numbers, booleans, escapes, macros/preproc
		number = accent.magenta,
		boolean = accent.magenta,
		constant = accent.magenta,
		constant_builtin = accent.magenta,
		variant = accent.magenta,
		string_escape = accent.magenta,
		string_special = accent.magenta,
		preproc = accent.magenta,
		attribute = accent.magenta,
		decorator = accent.magenta,
		special = accent.magenta,
	},
	diff = {
		add = "#0a2a20",
		change = "#092536",
		delete = "#2a1120",
		text = "#133d58",
		add_inline = "#154734",
		delete_inline = "#4a1c36",
		added = accent.green,
		changed = accent.blue,
		deleted = accent.magenta,
	},
	neogit = {
		green = accent.green,
		blue = accent.blue,
		cyan = accent.cyan,
		purple = accent.violet,
		magenta = accent.magenta,
		orange = accent.magenta,
		yellow = accent.yellow,
		red = accent.magenta,
	},
	terminal = {
		black = base.base02,
		red = accent.magenta,
		green = accent.green,
		yellow = accent.yellow,
		blue = accent.blue,
		magenta = accent.magenta,
		cyan = accent.cyan,
		white = base.base2,
		bright_black = base.base01,
		bright_red = accent.magenta,
		bright_green = base.base00,
		bright_yellow = base.base0,
		bright_blue = base.base1,
		bright_magenta = accent.violet,
		bright_cyan = base.base1_bright,
		bright_white = base.base3,
	},
}
