-- solarized_minimal: a minimalist, functionally vivid Solarized Osaka scheme.
--
-- Philosophy:
--   - Keep Solarized Osaka's deep ocean-teal canvas (#00141a) and calm slate
--     neutrals for identifiers, calls, operators, punctuation, and comments.
--   - Vivid Solarized accents cover distinct semantic roles:
--       * Green   -> keywords & control flow, diff additions
--       * Blue    -> function/method definitions & constructors
--       * Yellow  -> types, structs, enums, interfaces, warnings
--       * Cyan    -> strings, characters, regexes
--       * Magenta -> numbers, booleans, constants, escapes, macros/preproc,
--                    errors & deletions (no red/orange tones)
--
-- Usage: vim.cmd.colorscheme("solarized_minimal")

local palette = require("solarized_minimal.palette")

local M = {}

function M.load()
	local p = palette
	local ui, syn = p.ui, p.syntax
	local diff, neo = p.diff, p.neogit

	vim.o.background = "dark"
	vim.cmd.highlight("clear")
	vim.g.colors_name = "solarized_minimal"

	local hi = function(name, attrs)
		vim.api.nvim_set_hl(0, name, attrs)
	end
	local link = function(name, target)
		vim.api.nvim_set_hl(0, name, { link = target })
	end

	-- General UI
	hi("Normal", { fg = ui.text, bg = ui.background })
	link("NormalNC", "Normal")
	hi("NormalFloat", { fg = ui.text, bg = ui.elevated_background })
	hi("FloatBorder", { fg = ui.border_focused, bg = ui.elevated_background })
	hi("FloatTitle", { fg = syn.title, bg = ui.elevated_background, bold = true })
	hi("FloatFooter", { fg = ui.text_muted, bg = ui.elevated_background })
	hi("FloatShadow", { bg = ui.background })
	hi("FloatShadowThrough", { bg = ui.background })
	hi("Cursor", { fg = ui.background, bg = ui.cursor })
	link("lCursor", "Cursor")
	link("TermCursor", "Cursor")
	link("CursorIM", "Cursor")
	hi("CursorLine", { bg = ui.active_line_background })
	hi("CursorColumn", { bg = ui.active_line_background })
	hi("ColorColumn", { bg = ui.wrap_guide })
	hi("LineNr", { fg = ui.line_number, bg = ui.gutter_background })
	link("LineNrAbove", "LineNr")
	link("LineNrBelow", "LineNr")
	hi("CursorLineNr", { fg = ui.active_line_number, bg = ui.gutter_background, bold = true })
	link("CursorLineSign", "SignColumn")
	link("CursorLineFold", "FoldColumn")
	hi("SignColumn", { bg = ui.gutter_background })
	hi("FoldColumn", { fg = ui.indent_guide_active, bg = ui.gutter_background })
	hi("Folded", { fg = ui.text_muted, bg = ui.highlighted_line_background })
	hi("VertSplit", { fg = ui.border_variant })
	hi("WinSeparator", { fg = ui.border_variant })
	hi("StatusLine", { fg = ui.text, bg = ui.status_bar_background })
	hi("StatusLineNC", { fg = ui.text_disabled, bg = ui.status_bar_background })
	link("StatusLineTerm", "StatusLine")
	link("StatusLineTermNC", "StatusLineNC")
	hi("WinBar", { fg = ui.text_bright, bg = ui.background, bold = true })
	hi("WinBarNC", { fg = ui.text_muted, bg = ui.background })
	hi("TabLine", { fg = ui.text_muted, bg = ui.tab_bar_background })
	hi("TabLineSel", { fg = ui.text_bright, bg = ui.tab_active_background, bold = true })
	hi("TabLineFill", { bg = ui.tab_bar_background })
	hi("Pmenu", { fg = ui.text, bg = ui.float_background })
	hi("PmenuSel", { fg = ui.text_bright, bg = ui.element_selected, bold = true })
	link("PmenuKind", "Pmenu")
	link("PmenuKindSel", "PmenuSel")
	link("PmenuExtra", "Pmenu")
	link("PmenuExtraSel", "PmenuSel")
	hi("PmenuMatch", { fg = syn["function"], bold = true })
	hi("PmenuMatchSel", { fg = syn["function"], bg = ui.element_selected, bold = true })
	hi("PmenuSbar", { bg = ui.elevated_background })
	hi("PmenuThumb", { bg = ui.scrollbar_thumb })
	hi("PmenuBorder", { fg = ui.border_focused, bg = ui.float_background })
	hi("PmenuShadow", { bg = ui.background })
	hi("PmenuShadowThrough", { bg = ui.background })
	hi("Visual", { bg = ui.selection })
	link("VisualNOS", "Visual")
	hi("Search", { fg = ui.background, bg = ui.search_match, bold = true })
	hi("IncSearch", { fg = ui.background, bg = ui.search_active, bold = true })
	link("CurSearch", "IncSearch")
	link("Substitute", "IncSearch")
	link("QuickFixLine", "Visual")
	link("SnippetTabstop", "Visual")
	link("SnippetTabstopActive", "IncSearch")
	hi("PreInsert", { fg = ui.text_muted })
	hi("MatchParen", { fg = ui.text_bright, bg = p.base.base02_bright, bold = true })
	hi("NonText", { fg = ui.invisible })
	hi("EndOfBuffer", { fg = ui.background })
	hi("SpecialKey", { fg = ui.invisible })
	link("Whitespace", "NonText")
	hi("Conceal", { fg = ui.text_muted, bg = ui.background })
	hi("Ignore", { fg = ui.hidden })
	hi("Error", { fg = ui.error, bg = ui.error_background })
	hi("ErrorMsg", { fg = ui.error, bold = true })
	hi("WarningMsg", { fg = ui.warning })
	hi("ModeMsg", { fg = ui.text_bright, bold = true })
	hi("MoreMsg", { fg = ui.success, bold = true })
	link("Question", "MoreMsg")
	hi("Title", { fg = syn.title, bold = true })
	hi("Directory", { fg = syn["function"] })
	hi("WildMenu", { fg = ui.background, bg = ui.search_match, bold = true })
	hi("Todo", { fg = ui.background, bg = ui.search_match, bold = true })
	hi("MsgArea", { fg = ui.text, bg = ui.background })
	hi("MsgSeparator", { fg = ui.border, bg = ui.status_bar_background })
	hi("OkMsg", { fg = ui.success, bold = true })
	hi("StderrMsg", { fg = ui.error, bold = true })
	hi("StdoutMsg", { fg = ui.text })
	link("ComplHint", "Comment")
	hi("ComplHintMore", { fg = ui.text_muted })
	hi("ComplMatchIns", { fg = ui.background, bg = syn["function"] })

	-- Spell
	hi("SpellBad", { sp = ui.error, undercurl = true })
	hi("SpellCap", { sp = ui.warning, underdashed = true })
	hi("SpellLocal", { sp = ui.info, underdotted = true })
	hi("SpellRare", { sp = ui.hint, underdotted = true })

	-- Diffs and version control
	hi("Added", { fg = diff.added })
	hi("Changed", { fg = diff.changed })
	hi("Removed", { fg = diff.deleted })
	hi("DiffAdd", { bg = diff.add })
	hi("DiffChange", { bg = diff.change })
	hi("DiffDelete", { fg = diff.deleted, bg = diff.delete })
	hi("DiffText", { bg = diff.text, bold = true })
	link("DiffTextAdd", "DiffText")
	hi("diffAdded", { fg = diff.added })
	hi("diffRemoved", { fg = diff.deleted })
	hi("diffChanged", { fg = diff.changed })
	hi("diffLine", { fg = neo.cyan })
	hi("diffFile", { fg = neo.blue })
	hi("diffNewFile", { fg = diff.added })
	hi("diffOldFile", { fg = diff.deleted })
	hi("diffIndexLine", { fg = ui.text_muted })
	hi("MiniDiffSignAdd", { fg = diff.added })
	hi("MiniDiffSignChange", { fg = diff.changed })
	hi("MiniDiffSignDelete", { fg = diff.deleted })
	link("MiniDiffOverAdd", "DiffAdd")
	link("MiniDiffOverChange", "DiffText")
	link("MiniDiffOverChangeBuf", "DiffText")
	link("MiniDiffOverContext", "DiffChange")
	link("MiniDiffOverContextBuf", "DiffChange")
	link("MiniDiffOverDelete", "DiffDelete")

	-- Diagnostics and LSP
	hi("DiagnosticError", { fg = ui.error })
	hi("DiagnosticWarn", { fg = ui.warning })
	hi("DiagnosticInfo", { fg = ui.info })
	hi("DiagnosticHint", { fg = ui.hint })
	hi("DiagnosticOk", { fg = ui.success })
	hi("DiagnosticVirtualTextError", { fg = ui.error, bg = ui.error_background })
	hi("DiagnosticVirtualTextWarn", { fg = ui.warning, bg = ui.warning_background })
	hi("DiagnosticVirtualTextInfo", { fg = ui.info, bg = ui.info_background })
	hi("DiagnosticVirtualTextHint", { fg = ui.hint, bg = ui.hint_background })
	hi("DiagnosticVirtualTextOk", { fg = ui.success })
	link("DiagnosticVirtualLinesError", "DiagnosticVirtualTextError")
	link("DiagnosticVirtualLinesWarn", "DiagnosticVirtualTextWarn")
	link("DiagnosticVirtualLinesInfo", "DiagnosticVirtualTextInfo")
	link("DiagnosticVirtualLinesHint", "DiagnosticVirtualTextHint")
	link("DiagnosticVirtualLinesOk", "DiagnosticVirtualTextOk")
	link("DiagnosticFloatingError", "DiagnosticError")
	link("DiagnosticFloatingWarn", "DiagnosticWarn")
	link("DiagnosticFloatingInfo", "DiagnosticInfo")
	link("DiagnosticFloatingHint", "DiagnosticHint")
	link("DiagnosticFloatingOk", "DiagnosticOk")
	link("DiagnosticSignError", "DiagnosticError")
	link("DiagnosticSignWarn", "DiagnosticWarn")
	link("DiagnosticSignInfo", "DiagnosticInfo")
	link("DiagnosticSignHint", "DiagnosticHint")
	link("DiagnosticSignOk", "DiagnosticOk")
	hi("DiagnosticUnderlineError", { sp = ui.error, undercurl = true })
	hi("DiagnosticUnderlineWarn", { sp = ui.warning, undercurl = true })
	hi("DiagnosticUnderlineInfo", { sp = ui.info, underdashed = true })
	hi("DiagnosticUnderlineHint", { sp = ui.hint, underdotted = true })
	hi("DiagnosticUnderlineOk", { sp = ui.success, undercurl = true })
	hi("DiagnosticUnnecessary", { fg = ui.text_disabled })
	hi("DiagnosticDeprecated", { sp = ui.deleted, strikethrough = true })
	hi("LspReferenceText", { bg = ui.document_highlight_read })
	hi("LspReferenceRead", { bg = ui.document_highlight_read })
	hi("LspReferenceWrite", { bg = ui.document_highlight_write })
	hi("LspReferenceTarget", { bg = ui.document_highlight_write, bold = true })
	hi("LspSignatureActiveParameter", { fg = ui.text_bright, bg = ui.document_highlight_write, bold = true })
	hi("LspInlayHint", { fg = ui.text_disabled, italic = true })
	hi("LspCodeLens", { fg = ui.text_disabled })
	hi("LspCodeLensSeparator", { fg = ui.invisible })

	-- Classic syntax groups
	hi("Comment", { fg = syn.comment, italic = true })
	hi("Constant", { fg = syn.constant })
	hi("String", { fg = syn.string })
	hi("Character", { fg = syn.character })
	hi("Number", { fg = syn.number })
	hi("Boolean", { fg = syn.boolean })
	hi("Float", { fg = syn.number })
	hi("Identifier", { fg = syn.variable })
	hi("Function", { fg = syn["function"] })
	hi("Statement", { fg = syn.keyword })
	hi("Conditional", { fg = syn.keyword })
	hi("Repeat", { fg = syn.keyword })
	hi("Label", { fg = syn.label })
	hi("Operator", { fg = syn.operator })
	hi("Keyword", { fg = syn.keyword })
	hi("Exception", { fg = syn.keyword })
	hi("PreProc", { fg = syn.preproc })
	hi("Include", { fg = syn.keyword })
	hi("Define", { fg = syn.preproc })
	hi("Macro", { fg = syn.preproc })
	hi("PreCondit", { fg = syn.preproc })
	hi("StorageClass", { fg = syn.keyword })
	hi("Structure", { fg = syn.keyword })
	hi("Typedef", { fg = syn.keyword })
	hi("Type", { fg = syn.type })
	hi("Special", { fg = syn.special })
	hi("SpecialChar", { fg = syn.string_escape })
	hi("Tag", { fg = syn.tag })
	hi("Delimiter", { fg = syn.punctuation })
	hi("SpecialComment", { fg = syn.comment_documentation, bold = true, italic = true })
	hi("Debug", { fg = syn.special })
	hi("Underlined", { fg = syn.link_text, underline = true })

	-- Treesitter captures
	hi("@variable", { fg = syn.variable })
	hi("@variable.builtin", { fg = syn.variable_builtin })
	hi("@variable.parameter", { fg = syn.variable_parameter })
	hi("@variable.parameter.builtin", { fg = syn.variable_builtin })
	hi("@variable.member", { fg = syn.variable_member })
	hi("@constant", { fg = syn.constant })
	hi("@constant.builtin", { fg = syn.constant_builtin })
	hi("@constant.macro", { fg = syn.preproc })
	hi("@module", { fg = syn.namespace })
	hi("@module.builtin", { fg = syn.variable_builtin })
	hi("@label", { fg = syn.label })
	hi("@string", { fg = syn.string })
	hi("@string.documentation", { fg = syn.comment_documentation, italic = true })
	hi("@string.regexp", { fg = syn.string_regex })
	hi("@string.escape", { fg = syn.string_escape, bold = true })
	hi("@string.special", { fg = syn.string_special })
	hi("@string.special.symbol", { fg = syn.constant })
	hi("@string.special.path", { fg = syn.string })
	hi("@string.special.url", { fg = syn.link_uri, underline = true })
	hi("@character", { fg = syn.character })
	hi("@character.special", { fg = syn.string_escape })
	hi("@boolean", { fg = syn.boolean })
	hi("@number", { fg = syn.number })
	hi("@number.float", { fg = syn.number })
	hi("@type", { fg = syn.type })
	hi("@type.builtin", { fg = syn.type_builtin })
	hi("@type.definition", { fg = syn.type, bold = true })
	hi("@attribute", { fg = syn.attribute })
	hi("@attribute.builtin", { fg = syn.decorator })
	hi("@decorator", { fg = syn.decorator })
	hi("@property", { fg = syn.property })
	hi("@function", { fg = syn["function"], bold = true })
	hi("@function.builtin", { fg = syn.function_builtin })
	hi("@function.call", { fg = syn.function_call })
	hi("@function.macro", { fg = syn.preproc })
	hi("@function.method", { fg = syn.method, bold = true })
	hi("@function.method.call", { fg = syn.method_call })
	hi("@constructor", { fg = syn.constructor })
	hi("@operator", { fg = syn.operator })
	hi("@keyword", { fg = syn.keyword })
	hi("@keyword.conditional", { fg = syn.keyword })
	hi("@keyword.conditional.ternary", { fg = syn.operator })
	hi("@keyword.coroutine", { fg = syn.keyword })
	hi("@keyword.debug", { fg = syn.special })
	hi("@keyword.directive", { fg = syn.preproc })
	hi("@keyword.directive.define", { fg = syn.preproc })
	hi("@keyword.exception", { fg = syn.keyword })
	hi("@keyword.function", { fg = syn.keyword })
	hi("@keyword.import", { fg = syn.keyword })
	hi("@keyword.modifier", { fg = syn.keyword })
	hi("@keyword.operator", { fg = syn.keyword })
	hi("@keyword.repeat", { fg = syn.keyword })
	hi("@keyword.return", { fg = syn.keyword })
	hi("@keyword.type", { fg = syn.keyword })
	hi("@punctuation.delimiter", { fg = syn.punctuation_delimiter })
	hi("@punctuation.bracket", { fg = syn.punctuation_bracket })
	hi("@punctuation.special", { fg = syn.punctuation_special })
	hi("@punctuation", { fg = syn.punctuation })
	hi("@comment", { fg = syn.comment, italic = true })
	hi("@comment.documentation", { fg = syn.comment_documentation, italic = true })
	hi("@comment.error", { fg = ui.background, bg = ui.error, bold = true })
	hi("@comment.warning", { fg = ui.background, bg = ui.warning, bold = true })
	hi("@comment.todo", { fg = ui.background, bg = ui.search_match, bold = true })
	hi("@comment.note", { fg = ui.background, bg = ui.hint, bold = true })
	hi("@diff.plus", { fg = diff.added })
	hi("@diff.minus", { fg = diff.deleted })
	hi("@diff.delta", { fg = diff.changed })
	hi("@none", {})

	-- Markup
	hi("@markup.strong", { fg = ui.text_bright, bold = true })
	hi("@markup.italic", { italic = true })
	hi("@markup.strikethrough", { strikethrough = true })
	hi("@markup.underline", { underline = true })
	hi("@markup.heading", { fg = syn.title, bold = true })
	hi("@markup.heading.1", { fg = syn.title, bold = true })
	hi("@markup.heading.2", { fg = syn.title, bold = true })
	for level = 3, 6 do
		hi("@markup.heading." .. level, { fg = ui.text_bright, bold = true })
	end
	hi("@markup.link", { fg = syn.link_text, underline = true })
	hi("@markup.link.label", { fg = syn.link_text })
	hi("@markup.link.url", { fg = syn.link_uri, underline = true })
	hi("@markup.raw", { fg = syn.text_literal })
	hi("@markup.raw.block", { fg = syn.text_literal })
	hi("@markup.list", { fg = syn.punctuation })
	hi("@markup.list.checked", { fg = ui.success })
	hi("@markup.list.unchecked", { fg = ui.text_muted })
	hi("@markup.math", { fg = syn.string_special })
	hi("@markup.quote", { fg = syn.comment_documentation, italic = true })

	-- Legacy text & Treesitter captures
	hi("@text.literal", { fg = syn.text_literal })
	hi("@text.reference", { fg = syn.link_text })
	hi("@text.title", { fg = syn.title, bold = true })
	hi("@text.uri", { fg = syn.link_uri, underline = true })
	hi("@text.underline", { underline = true })
	hi("@text.todo", { fg = ui.background, bg = ui.search_match, bold = true })
	hi("@text.note", { fg = ui.background, bg = ui.hint, bold = true })
	hi("@text.warning", { fg = ui.background, bg = ui.warning, bold = true })
	hi("@text.danger", { fg = ui.background, bg = ui.error, bold = true })
	hi("@text.diff.add", { fg = diff.added })
	hi("@text.diff.delete", { fg = diff.deleted })
	hi("@text.diff.change", { fg = diff.changed })
	hi("@text.emphasis", { italic = true })
	hi("@text.strong", { fg = ui.text_bright, bold = true })
	hi("@text.math", { fg = syn.string_special })
	hi("@field", { fg = syn.property })
	hi("@parameter", { fg = syn.variable_parameter })
	hi("@namespace", { fg = syn.namespace })
	hi("@method", { fg = syn.method, bold = true })
	hi("@conditional", { fg = syn.keyword })
	hi("@repeat", { fg = syn.keyword })
	hi("@include", { fg = syn.keyword })
	hi("@exception", { fg = syn.keyword })
	hi("@storageclass", { fg = syn.keyword })
	hi("@structure", { fg = syn.keyword })
	hi("@typedef", { fg = syn.keyword })
	hi("@define", { fg = syn.preproc })
	hi("@macro", { fg = syn.preproc })
	hi("@preproc", { fg = syn.preproc })
	hi("@debug", { fg = syn.special })
	hi("@tag", { fg = syn.tag })
	hi("@tag.builtin", { fg = syn.tag })
	hi("@tag.delimiter", { fg = syn.punctuation })
	hi("@tag.attribute", { fg = syn.property })
	hi("@text", { fg = ui.text })

	-- LSP semantic tokens
	-- Clear broad groups so Treesitter's finer captures (e.g. definition vs
	-- call, builtins, constants) aren't flattened by LSP defaults.
	hi("@lsp.type.class", { fg = syn.type })
	hi("@lsp.type.comment", {})
	hi("@lsp.type.decorator", { fg = syn.decorator })
	hi("@lsp.type.enum", { fg = syn.enum })
	hi("@lsp.type.enumMember", { fg = syn.variant })
	hi("@lsp.type.event", { fg = syn.type })
	hi("@lsp.type.function", {})
	hi("@lsp.type.interface", { fg = syn.type })
	hi("@lsp.type.keyword", {})
	hi("@lsp.type.macro", { fg = syn.preproc })
	hi("@lsp.type.method", {})
	hi("@lsp.type.modifier", {})
	hi("@lsp.type.namespace", { fg = syn.namespace })
	hi("@lsp.type.number", { fg = syn.number })
	hi("@lsp.type.operator", {})
	hi("@lsp.type.parameter", { fg = syn.variable_parameter })
	hi("@lsp.type.property", { fg = syn.property })
	hi("@lsp.type.regexp", { fg = syn.string_regex })
	hi("@lsp.type.string", {})
	hi("@lsp.type.struct", { fg = syn.type })
	hi("@lsp.type.type", { fg = syn.type })
	hi("@lsp.type.typeParameter", { fg = syn.type })
	hi("@lsp.type.variable", {})
	hi("@lsp.typemod.function.declaration", { fg = syn["function"], bold = true })
	hi("@lsp.typemod.function.definition", { fg = syn["function"], bold = true })
	hi("@lsp.typemod.method.declaration", { fg = syn.method, bold = true })
	hi("@lsp.typemod.method.definition", { fg = syn.method, bold = true })
	hi("@lsp.typemod.function.defaultLibrary", { fg = syn.function_builtin })
	hi("@lsp.typemod.variable.defaultLibrary", { fg = syn.variable_builtin })
	hi("@lsp.mod.deprecated", { sp = ui.deleted, strikethrough = true })

	-- Plugin integrations: indent guides, hipatterns, cursorword, hop, opencode
	hi("IblIndent", { fg = ui.indent_guide })
	hi("IblScope", { fg = ui.indent_guide_active })
	link("IblWhitespace", "IblIndent")
	hi("MiniHipatternsFixme", { fg = ui.background, bg = ui.error, bold = true })
	hi("MiniHipatternsHack", { fg = ui.background, bg = ui.warning, bold = true })
	hi("MiniHipatternsTodo", { fg = ui.background, bg = ui.info, bold = true })
	hi("MiniHipatternsNote", { fg = ui.background, bg = ui.hint, bold = true })
	hi("MiniCursorword", { bg = ui.document_highlight_read })
	link("MiniCursorwordCurrent", "MiniCursorword")
	hi("HopNextKey", { fg = ui.background, bg = neo.magenta, bold = true })
	hi("HopNextKey1", { fg = ui.background, bg = neo.cyan, bold = true })
	hi("HopNextKey2", { fg = neo.blue, bold = true })
	hi("HopUnmatched", { fg = ui.text_disabled })
	hi("OpencodeContextPlaceholder", { fg = ui.text_disabled, italic = true })
	hi("OpencodeContextValue", { fg = ui.text_bright, bold = true })

	-- Mini.files
	link("MiniFilesNormal", "NormalFloat")
	link("MiniFilesBorder", "FloatBorder")
	link("MiniFilesTitle", "FloatTitle")
	hi("MiniFilesTitleFocused", { fg = ui.text_bright, bg = ui.elevated_background, bold = true })
	hi("MiniFilesDirectory", { fg = syn["function"] })
	hi("MiniFilesFile", { fg = ui.text })
	hi("MiniFilesCursorLine", { bg = ui.element_selected })

	-- Mini.statusline
	hi("MiniStatuslineModeNormal", { fg = neo.blue, bg = ui.status_bar_background, bold = true })
	hi("MiniStatuslineModeInsert", { fg = neo.green, bg = ui.status_bar_background, bold = true })
	hi("MiniStatuslineModeVisual", { fg = neo.magenta, bg = ui.status_bar_background, bold = true })
	hi("MiniStatuslineModeReplace", { fg = neo.red, bg = ui.status_bar_background, bold = true })
	hi("MiniStatuslineModeCommand", { fg = neo.yellow, bg = ui.status_bar_background, bold = true })
	hi("MiniStatuslineModeOther", { fg = neo.cyan, bg = ui.status_bar_background, bold = true })
	hi("MiniStatuslineDevinfo", { fg = ui.text, bg = ui.status_bar_background })
	hi("MiniStatuslineFilename", { fg = ui.text_muted, bg = ui.status_bar_background })
	hi("MiniStatuslineFileinfo", { fg = ui.text_muted, bg = ui.status_bar_background })
	hi("MiniStatuslineInactive", { fg = ui.text_disabled, bg = ui.status_bar_background })

	-- Mini.tabline
	hi("MiniTablineFill", { bg = ui.tab_bar_background })
	hi("MiniTablineCurrent", { fg = ui.text_bright, bg = ui.tab_active_background, bold = true })
	hi("MiniTablineVisible", { fg = ui.text_muted, bg = ui.tab_bar_background })
	hi("MiniTablineHidden", { fg = ui.text_disabled, bg = ui.tab_bar_background })
	hi("MiniTablineModifiedCurrent", { fg = ui.background, bg = ui.warning, bold = true })
	hi("MiniTablineModifiedVisible", { fg = ui.warning, bg = ui.tab_bar_background })
	hi("MiniTablineModifiedHidden", { fg = ui.text_muted, bg = ui.tab_bar_background })
	hi("MiniTablineTabpagesection", { fg = ui.background, bg = neo.blue, bold = true })
	hi("MiniTablineTrunc", { fg = ui.text_disabled, bg = ui.tab_bar_background })

	-- Telescope
	link("TelescopeNormal", "NormalFloat")
	link("TelescopeBorder", "FloatBorder")
	link("TelescopeTitle", "FloatTitle")
	link("TelescopePromptNormal", "NormalFloat")
	link("TelescopePromptBorder", "FloatBorder")
	link("TelescopePromptTitle", "FloatTitle")
	link("TelescopeResultsNormal", "NormalFloat")
	link("TelescopeResultsBorder", "FloatBorder")
	link("TelescopeResultsTitle", "FloatTitle")
	link("TelescopePreviewNormal", "NormalFloat")
	link("TelescopePreviewBorder", "FloatBorder")
	link("TelescopePreviewTitle", "FloatTitle")
	hi("TelescopeSelection", { fg = ui.text_bright, bg = ui.element_selected })
	hi("TelescopeSelectionCaret", { fg = neo.blue, bg = ui.element_selected, bold = true })
	hi("TelescopeMultiSelection", { fg = ui.text_bright, bg = ui.element_hover })
	hi("TelescopeMultiIcon", { fg = neo.cyan })
	hi("TelescopeMatching", { fg = neo.yellow, bold = true })
	hi("TelescopePromptPrefix", { fg = neo.blue, bold = true })
	hi("TelescopePromptCounter", { fg = ui.text_disabled })
	link("TelescopeResultsComment", "Comment")
	link("TelescopeResultsLineNr", "LineNr")
	link("TelescopeResultsNumber", "Number")
	link("TelescopeResultsConstant", "Constant")
	link("TelescopeResultsString", "String")
	link("TelescopeResultsFunction", "Function")
	link("TelescopeResultsVariable", "Identifier")
	link("TelescopeResultsIdentifier", "Identifier")
	link("TelescopeResultsOperator", "Operator")
	link("TelescopeResultsSpecialComment", "SpecialComment")
	link("TelescopeResultsClass", "Type")
	link("TelescopeResultsStruct", "Type")
	link("TelescopeResultsMethod", "Function")
	link("TelescopeResultsField", "@variable.member")
	link("TelescopeResultsDiffAdd", "DiffAdd")
	link("TelescopeResultsDiffChange", "DiffChange")
	link("TelescopeResultsDiffDelete", "DiffDelete")
	link("TelescopeResultsDiffUntracked", "Comment")
	hi("TelescopeKeymap", { fg = ui.text_muted })

	-- Trouble
	link("TroubleNormal", "Normal")
	link("TroubleNormalNC", "Normal")
	hi("TroubleText", { fg = ui.text })
	hi("TroubleFilename", { fg = ui.text_bright, bold = true })
	hi("TroubleBasename", { fg = ui.text_bright })
	hi("TroubleDirectory", { fg = ui.text_muted })
	hi("TroubleIcon", { fg = ui.text_muted })
	hi("TroubleIconDirectory", { fg = syn["function"] })
	hi("TroubleIndent", { fg = ui.indent_guide })
	hi("TroubleCount", { fg = ui.background, bg = neo.blue, bold = true })
	hi("TroublePos", { fg = ui.text_disabled })
	hi("TroubleSource", { fg = ui.text_disabled })
	hi("TroubleCode", { fg = ui.text_muted })
	hi("TroubleFoldIcon", { fg = ui.text_muted })
	link("TroublePreview", "Visual")
	link("TroubleStatusline", "StatusLine")

	-- Neogit
	local neogit_graph = {
		Author = neo.orange,
		Red = neo.red,
		White = ui.text_bright,
		Yellow = neo.yellow,
		Green = neo.green,
		Cyan = neo.cyan,
		Blue = neo.blue,
		Purple = neo.purple,
		Gray = ui.text_disabled,
		Orange = neo.orange,
	}
	for name, fg in pairs(neogit_graph) do
		hi("NeogitGraph" .. name, { fg = fg })
		hi("NeogitGraphBold" .. name, { fg = fg, bold = true })
	end
	link("NeogitSignatureGood", "NeogitGraphGreen")
	link("NeogitSignatureBad", "NeogitGraphBoldRed")
	link("NeogitSignatureGoodUnknown", "NeogitGraphBlue")
	link("NeogitSignatureGoodExpired", "NeogitGraphOrange")
	link("NeogitSignatureGoodExpiredKey", "NeogitGraphYellow")
	link("NeogitSignatureGoodRevokedKey", "NeogitGraphRed")
	link("NeogitSignatureMissing", "NeogitGraphPurple")
	link("NeogitSignatureNone", "NeogitSubtleText")

	local neogit_changes = {
		Modified = diff.changed,
		Added = diff.added,
		Deleted = diff.deleted,
		Renamed = neo.purple,
		Updated = ui.warning,
		Copied = neo.cyan,
		Unmerged = neo.orange,
		NewFile = diff.added,
	}
	for name, fg in pairs(neogit_changes) do
		hi("NeogitChange" .. name, { fg = fg, bold = true, italic = true })
	end
	local neogit_change_codes = {
		M = "Modified",
		A = "Added",
		N = "NewFile",
		D = "Deleted",
		C = "Copied",
		U = "Updated",
		R = "Renamed",
		T = "Updated",
		DD = "Unmerged",
		UU = "Unmerged",
		AA = "Unmerged",
		DU = "Unmerged",
		UD = "Unmerged",
		AU = "Unmerged",
		UA = "Unmerged",
	}
	for code, base in pairs(neogit_change_codes) do
		for _, suffix in ipairs({ "untracked", "unstaged", "staged" }) do
			link("NeogitChange" .. code .. suffix, "NeogitChange" .. base)
		end
	end

	link("NeogitNormal", "Normal")
	link("NeogitNormalFloat", "NormalFloat")
	link("NeogitFloatBorder", "FloatBorder")
	link("NeogitCursorLine", "CursorLine")
	link("NeogitCursorLineNr", "CursorLineNr")
	link("NeogitWinSeparator", "WinSeparator")
	link("NeogitSubtleText", "Comment")
	link("NeogitSignColumn", "SignColumn")
	link("NeogitFold", "Folded")
	link("NeogitFoldColumn", "FoldColumn")
	hi("NeogitBranch", { fg = neo.blue, bold = true })
	hi("NeogitBranchHead", { fg = neo.blue, bold = true, underline = true })
	hi("NeogitRemote", { fg = neo.green, bold = true })
	hi("NeogitTagName", { fg = neo.yellow })
	hi("NeogitTagDistance", { fg = neo.cyan })
	hi("NeogitObjectId", { fg = ui.text_disabled })
	hi("NeogitStash", { fg = ui.text_disabled })
	hi("NeogitStatusHEAD", { fg = neo.yellow, bold = true })
	hi("NeogitFilePath", { fg = neo.blue, italic = true })
	hi("NeogitSectionHeader", { fg = neo.blue, bold = true })
	hi("NeogitSectionHeaderCount", { fg = neo.yellow })
	for _, name in ipairs({
		"NeogitUntrackedfiles",
		"NeogitUnstagedchanges",
		"NeogitUnmergedchanges",
		"NeogitUnpulledchanges",
		"NeogitUnpushedchanges",
		"NeogitRecentcommits",
		"NeogitStagedchanges",
		"NeogitStashes",
		"NeogitMerging",
		"NeogitBisecting",
		"NeogitRebasing",
		"NeogitPicking",
		"NeogitReverting",
	}) do
		link(name, "NeogitSectionHeader")
	end
	hi("NeogitUnmergedInto", { fg = neo.yellow, bold = true })
	hi("NeogitUnpushedTo", { fg = neo.yellow, bold = true })
	hi("NeogitUnpulledFrom", { fg = neo.yellow, bold = true })
	hi("NeogitHunkHeader", { fg = neo.cyan, bg = ui.element_selected, bold = true })
	hi("NeogitHunkHeaderHighlight", { fg = neo.yellow, bg = ui.element_selected, bold = true })
	hi("NeogitHunkHeaderCursor", { fg = neo.cyan, bg = ui.element_hover, bold = true })
	hi("NeogitHunkMergeHeader", { fg = neo.purple, bg = ui.element_hover, bold = true })
	hi("NeogitHunkMergeHeaderHighlight", { fg = neo.yellow, bg = ui.element_selected, bold = true })
	hi("NeogitHunkMergeHeaderCursor", { fg = neo.purple, bg = ui.element_hover, bold = true })
	hi("NeogitDiffHeader", { fg = neo.blue, bg = ui.element_hover, bold = true })
	hi("NeogitDiffHeaderHighlight", { fg = neo.yellow, bg = ui.element_hover, bold = true })
	hi("NeogitDiffHeaderCursor", { fg = neo.blue, bg = ui.element_selected, bold = true })
	hi("NeogitDiffContext", { bg = ui.highlighted_line_background })
	hi("NeogitDiffContextHighlight", { bg = ui.element_hover })
	hi("NeogitDiffContextCursor", { bg = ui.active_line_background })
	hi("NeogitDiffAdd", { bg = diff.add })
	hi("NeogitDiffAddHighlight", { fg = ui.text_bright, bg = diff.add_inline })
	hi("NeogitDiffAddCursor", { fg = diff.added, bg = ui.active_line_background })
	hi("NeogitDiffDelete", { fg = diff.deleted, bg = diff.delete })
	hi("NeogitDiffDeleteHighlight", { fg = ui.text_bright, bg = diff.delete_inline })
	hi("NeogitDiffDeleteCursor", { fg = diff.deleted, bg = ui.active_line_background })
	hi("NeogitDiffAddInline", { fg = ui.text_bright, bg = diff.add_inline, bold = true })
	hi("NeogitDiffDeleteInline", { fg = ui.text_bright, bg = diff.delete_inline, bold = true })
	hi("NeogitDiffAdditions", { fg = diff.added })
	hi("NeogitDiffDeletions", { fg = diff.deleted })
	hi("NeogitActiveItem", { fg = ui.background, bg = neo.blue, bold = true })
	hi("NeogitPopupSectionTitle", { fg = neo.blue, bold = true })
	hi("NeogitPopupBranchName", { fg = neo.green })
	hi("NeogitPopupBold", { bold = true })
	hi("NeogitPopupSwitchKey", { fg = neo.cyan })
	hi("NeogitPopupOptionKey", { fg = neo.cyan })
	hi("NeogitPopupConfigKey", { fg = neo.cyan })
	hi("NeogitPopupActionKey", { fg = neo.cyan })
	hi("NeogitPopupSwitchEnabled", { fg = ui.text_bright })
	hi("NeogitPopupOptionEnabled", { fg = ui.text_bright })
	hi("NeogitPopupConfigEnabled", { fg = ui.text_bright })
	hi("NeogitPopupSwitchDisabled", { fg = ui.text_disabled })
	hi("NeogitPopupOptionDisabled", { fg = ui.text_disabled })
	hi("NeogitPopupConfigDisabled", { fg = ui.text_disabled })
	hi("NeogitPopupActionDisabled", { fg = ui.text_disabled })
	hi("NeogitCommitViewHeader", { fg = ui.text_bright, bg = ui.element_selected, bold = true })
	hi("NeogitCommitViewDescription", { fg = ui.text_muted })
	hi("NeogitFloatHeader", { fg = neo.blue, bg = ui.elevated_background, bold = true })
	hi("NeogitFloatHeaderHighlight", { fg = neo.yellow, bg = ui.element_selected, bold = true })
	hi("NeogitCommandText", { fg = ui.text_muted })
	hi("NeogitCommandTime", { fg = ui.text_disabled })
	hi("NeogitCommandCodeNormal", { fg = ui.text_bright })
	link("NeogitCommandCodeError", "ErrorMsg")

	-- Diffview
	link("DiffviewNormal", "Normal")
	link("DiffviewNonText", "NonText")
	link("DiffviewCursorLine", "CursorLine")
	link("DiffviewWinSeparator", "WinSeparator")
	link("DiffviewSignColumn", "SignColumn")
	link("DiffviewStatusLine", "StatusLine")
	link("DiffviewStatuslineNC", "StatusLineNC")
	link("DiffviewEndOfBuffer", "EndOfBuffer")
	link("DiffviewFilePanel", "Normal")
	hi("DiffviewFilePanelTitle", { fg = ui.text_bright, bold = true })
	hi("DiffviewFilePanelCounter", { fg = ui.text_muted, bold = true })
	hi("DiffviewFilePanelFileName", { fg = ui.text })
	link("DiffviewFilePanelPath", "Comment")
	link("DiffviewFilePanelSelected", "Visual")
	link("DiffviewFilePanelInsertions", "diffAdded")
	link("DiffviewFilePanelDeletions", "diffRemoved")
	link("DiffviewFilePanelConflicts", "DiagnosticWarn")
	link("DiffviewFilePanelRootPath", "DiffviewFilePanelTitle")
	link("DiffviewFolderName", "Directory")
	hi("DiffviewFolderSign", { fg = ui.text_muted })
	link("DiffviewHash", "Identifier")
	link("DiffviewReference", "Function")
	link("DiffviewStatusAdded", "diffAdded")
	link("DiffviewStatusUntracked", "diffAdded")
	link("DiffviewStatusModified", "diffChanged")
	link("DiffviewStatusRenamed", "diffChanged")
	link("DiffviewStatusCopied", "diffChanged")
	link("DiffviewStatusTypeChange", "diffChanged")
	link("DiffviewStatusTypeChanged", "diffChanged")
	link("DiffviewStatusUnmerged", "DiagnosticWarn")
	link("DiffviewStatusUnknown", "diffRemoved")
	link("DiffviewStatusDeleted", "diffRemoved")
	link("DiffviewStatusBroken", "diffRemoved")
	link("DiffviewStatusIgnored", "Comment")
	link("DiffviewDiffAdd", "DiffAdd")
	link("DiffviewDiffChange", "DiffChange")
	link("DiffviewDiffDelete", "DiffDelete")
	link("DiffviewDiffDeleteDim", "Comment")
	link("DiffviewDiffAddAsDelete", "DiffDelete")
	link("DiffviewDiffText", "DiffText")
	link("DiffviewDim1", "Comment")
	link("DiffviewPrimary", "Function")
	link("DiffviewSecondary", "String")

	-- Terminal ANSI colors (for toggleterm / :terminal)
	local t = p.terminal
	vim.g.terminal_color_0 = t.black
	vim.g.terminal_color_1 = t.red
	vim.g.terminal_color_2 = t.green
	vim.g.terminal_color_3 = t.yellow
	vim.g.terminal_color_4 = t.blue
	vim.g.terminal_color_5 = t.magenta
	vim.g.terminal_color_6 = t.cyan
	vim.g.terminal_color_7 = t.white
	vim.g.terminal_color_8 = t.bright_black
	vim.g.terminal_color_9 = t.bright_red
	vim.g.terminal_color_10 = t.bright_green
	vim.g.terminal_color_11 = t.bright_yellow
	vim.g.terminal_color_12 = t.bright_blue
	vim.g.terminal_color_13 = t.bright_magenta
	vim.g.terminal_color_14 = t.bright_cyan
	vim.g.terminal_color_15 = t.bright_white
end

return M
