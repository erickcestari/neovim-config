-- Port of my VS Code theme "Cestari Dark" (erickcestari.cestari-theme 0.3.0).
-- Syntax groups note the TextMate scope whose color they copy.
vim.cmd("highlight clear")
vim.g.colors_name = "cestari-dark"
vim.o.background = "dark"

local c = {
	bg = "#000000",
	bg_alt = "#0e0e0e", -- widgets, sidebar, inactive tabs
	code_bg = "#111111", -- textCodeBlock.background
	line = "#1f1f1f", -- subtle borders, indent guides, rulers
	border = "#2b2b2b",
	fg = "#ededed",
	soft = "#c8c8c8",
	muted = "#8f8f8f", -- operators, punctuation
	comment = "#808080",
	white = "#ffffff",
	accent = "#ff6b35", -- cursor and errors
	selection = "#54429f",
	orange = "#ff8552", -- keywords
	violet = "#b09cf5", -- types and storage
	green = "#9ecb8b", -- strings, added
	amber = "#f2c078", -- constants, warnings
	blue = "#82b8f0", -- functions
	red = "#ff6b6b", -- removed
}

-- Highlights have no alpha, so VS Code's translucent colors are pre-blended onto the background.
-- alpha is the theme's last hex byte, e.g. 0xb3 for #54429fb3.
local function blend(hex, alpha, base)
	base = base or c.bg
	local out = "#"
	for i = 2, 6, 2 do
		local fg = tonumber(hex:sub(i, i + 1), 16)
		local bg = tonumber(base:sub(i, i + 1), 16)
		out = out .. string.format("%02x", math.floor((fg * alpha + bg * (255 - alpha)) / 255 + 0.5))
	end
	return out
end

local selected = { fg = c.white, bg = blend(c.selection, 0xb3, c.bg_alt) } -- list.activeSelection*

-- diffEditor.*; text highlights stack on top of the line color.
local diff_add = blend(c.green, 0x17)
local diff_del = blend(c.red, 0x1a)

local groups = {
	-- Editor UI
	Normal = { fg = c.fg, bg = c.bg },
	NormalFloat = { fg = c.fg, bg = c.bg_alt },
	FloatBorder = { fg = c.border, bg = c.bg_alt },
	FloatTitle = { fg = c.fg, bg = c.bg_alt, bold = true },
	Cursor = { fg = c.bg, bg = c.accent },
	TermCursor = { link = "Cursor" },
	CursorLine = { bg = blend(c.fg, 0x0d) },
	CursorColumn = { link = "CursorLine" },
	ColorColumn = { bg = c.line },
	LineNr = { fg = blend(c.muted, 0xbf) },
	CursorLineNr = { fg = c.fg },
	SignColumn = { bg = c.bg },
	FoldColumn = { fg = c.muted, bg = c.bg },
	Folded = { fg = c.muted, bg = blend(c.fg, 0x0f) },
	Visual = { bg = blend(c.selection, 0xb3) },
	Search = { bg = blend(c.selection, 0x73) },
	CurSearch = { fg = c.white, bg = c.selection }, -- opaque in place of VS Code's white border
	IncSearch = { link = "CurSearch" },
	Substitute = { link = "CurSearch" },
	MatchParen = { bg = c.border, bold = true }, -- brighter than VS Code, which also draws a border
	NonText = { fg = c.muted },
	EndOfBuffer = { fg = c.bg },
	Whitespace = { fg = c.border },
	Conceal = { fg = c.muted },
	Directory = { fg = c.blue },
	Title = { fg = c.fg, bold = true }, -- markup.heading
	Question = { fg = c.green },
	MoreMsg = { fg = c.green },
	ModeMsg = { fg = c.soft, bold = true },
	ErrorMsg = { fg = c.accent },
	WarningMsg = { fg = c.amber },
	WinSeparator = { fg = c.line },
	StatusLine = { fg = c.soft, bg = c.bg_alt },
	StatusLineNC = { fg = c.muted, bg = c.bg_alt },
	TabLine = { fg = c.muted, bg = c.bg_alt },
	TabLineFill = { bg = c.bg_alt },
	TabLineSel = { fg = c.fg, bg = c.bg },
	Pmenu = { fg = c.soft, bg = c.bg_alt },
	PmenuSel = selected,
	PmenuSbar = { bg = c.bg_alt },
	PmenuThumb = { bg = blend(c.muted, 0x40, c.bg_alt) },
	PmenuMatch = { fg = c.white, bold = true },
	PmenuMatchSel = { fg = c.white, bold = true },
	QuickFixLine = selected,
	SpellBad = { undercurl = true, sp = c.accent },
	SpellCap = { undercurl = true, sp = c.amber },
	SpellRare = { undercurl = true, sp = c.violet },
	SpellLocal = { undercurl = true, sp = c.blue },
	LspInlayHint = { fg = c.muted, bg = c.bg_alt },
	LspReferenceText = { bg = blend(c.fg, 0x1a) }, -- editor.wordHighlight*
	LspReferenceWrite = { bg = blend(c.fg, 0x29) },

	-- Diff and git
	DiffAdd = { bg = diff_add },
	DiffChange = { bg = blend(c.amber, 0x1a) },
	DiffDelete = { fg = c.border }, -- filler lines, drawn with fillchars diff
	DiffText = { bg = blend(c.amber, 0x40) },
	-- Old/new sides of a side-by-side diff, applied per window by the diffview hook
	DiffOldLine = { bg = diff_del },
	DiffOldText = { bg = blend(c.red, 0x33, diff_del) },
	DiffNewText = { bg = blend(c.green, 0x29, diff_add) },
	Added = { fg = c.green },
	Changed = { fg = c.amber },
	Removed = { fg = c.red },

	-- Diagnostics
	DiagnosticError = { fg = c.accent },
	DiagnosticWarn = { fg = c.amber },
	DiagnosticInfo = { fg = c.blue },
	DiagnosticHint = { fg = c.muted },
	DiagnosticOk = { fg = c.green },
	DiagnosticUnderlineError = { undercurl = true, sp = c.accent },
	DiagnosticUnderlineWarn = { undercurl = true, sp = c.amber },
	DiagnosticUnderlineInfo = { undercurl = true, sp = c.blue },
	DiagnosticUnderlineHint = { undercurl = true, sp = c.muted },
	DiagnosticUnderlineOk = { undercurl = true, sp = c.green },

	-- Syntax
	Comment = { fg = c.comment, italic = true }, -- comment
	SpecialComment = { link = "Comment" },
	Constant = { fg = c.amber }, -- constant
	String = { fg = c.green }, -- string
	Character = { link = "String" },
	Identifier = { fg = c.fg },
	Function = { fg = c.blue }, -- entity.name.function
	Statement = { fg = c.orange }, -- keyword
	Operator = { fg = c.muted }, -- keyword.operator
	PreProc = { fg = c.orange }, -- keyword.control.directive
	Macro = { link = "Function" }, -- support.macro
	Type = { fg = c.violet }, -- entity.name.type
	StorageClass = { link = "Type" }, -- storage.modifier
	Structure = { link = "Type" }, -- storage.type
	Special = { fg = c.amber }, -- constant.character.escape
	Delimiter = { fg = c.muted }, -- punctuation
	Tag = { fg = c.amber }, -- entity.name.tag
	Underlined = { fg = c.white, underline = true }, -- markup.underline.link
	Error = { fg = c.accent }, -- invalid
	Todo = { fg = c.amber, bold = true },

	-- Vim syntax: only groups whose default link lands on the wrong color
	rustDeclaration = { link = "Structure" }, -- from after/syntax/rust.vim
	rustStructure = { link = "Structure" },
	rustUnion = { link = "Structure" },
	rustTypedef = { link = "Structure" },
	rustEnumVariant = { link = "Type" },
	rustModPath = { link = "Type" },
	rustLifetime = { link = "Type" },
	rustSigil = { link = "Operator" },
	rustQuestionMark = { link = "Operator" },
	rustUnsafeKeyword = { link = "Keyword" },
	rustAttribute = { link = "Delimiter" },
	rustDerive = { link = "Delimiter" },
	rustAssert = { link = "Macro" },
	rustPanic = { link = "Macro" },
	jsonKeyword = { fg = c.blue }, -- support.type.property-name
	jsonQuote = { link = "Delimiter" },
	jsonNoise = { link = "Delimiter" },
	tomlKey = { fg = c.blue },
	yamlBlockMappingKey = { link = "Tag" },
	yamlFlowMappingKey = { link = "Tag" },
	yamlKeyValueDelimiter = { link = "Delimiter" },
	yamlFlowIndicator = { link = "Delimiter" },
	yamlPlainScalar = { link = "String" }, -- string.unquoted
	cDefine = { link = "PreProc" },

	-- Treesitter: only captures whose default link lands on the wrong color
	["@variable"] = { fg = c.fg },
	["@variable.builtin"] = { fg = c.amber }, -- variable.language
	["@constant.builtin"] = { link = "Constant" }, -- constant.language
	["@constant.lua"] = { link = "@variable" }, -- any capitalized name, like the usual module table M
	["@module"] = { link = "Type" }, -- entity.name.namespace
	["@module.builtin.lua"] = { link = "@variable" },
	["@function.builtin"] = { link = "Function" }, -- support.function
	["@constructor.lua"] = { link = "Delimiter" }, -- Lua tags table braces as constructors
	["@type.builtin"] = { link = "Type" }, -- support.type
	["@string.regexp"] = { link = "String" }, -- string.regexp
	["@property.json"] = { fg = c.blue }, -- support.type.property-name
	["@tag.attribute"] = { fg = c.blue }, -- entity.other.attribute-name
	["@tag.delimiter"] = { link = "Delimiter" }, -- punctuation.definition.tag
	["@markup.strong"] = { bold = true }, -- markup.bold
	["@markup.italic"] = { italic = true }, -- markup.italic
	["@markup.raw"] = { link = "String" }, -- markup.inline.raw
	["@markup.quote"] = { fg = c.muted }, -- markup.quote
	["@markup.list"] = { link = "Delimiter" }, -- punctuation.definition.list
	["@punctuation.special.markdown"] = { link = "Delimiter" }, -- quote markers
	["@markup.link"] = { link = "Delimiter" },
	["@markup.link.label"] = { link = "String" }, -- string.other.link.title
	["@markup.link.url"] = { link = "Underlined" },

	-- LSP semantic tokens. VS Code has them off, so an empty group leaves the syntax color alone;
	-- the rest fill in what Rust's syntax file can't tell apart.
	["@lsp.type.keyword"] = {},
	["@lsp.type.namespace.lua"] = {},
	["@lsp.type.macro"] = { link = "Macro" },
	["@lsp.type.builtinType"] = { link = "Type" },
	["@lsp.type.typeAlias"] = { link = "Type" },
	["@lsp.type.typeParameter"] = { link = "Type" },
	["@lsp.type.union"] = { link = "Type" },
	["@lsp.type.lifetime"] = { link = "Type" },
	["@lsp.type.derive"] = { link = "Type" },
	["@lsp.type.enumMember.rust"] = { link = "Type" }, -- entity.name.type, like any capitalized name
	["@lsp.type.const"] = { link = "Constant" }, -- constant.other.caps
	["@lsp.type.static"] = { link = "Constant" },
	["@lsp.type.selfKeyword"] = { link = "@variable.builtin" },
	["@lsp.type.selfTypeKeyword"] = { link = "@variable.builtin" },
	["@lsp.type.formatSpecifier"] = { link = "Special" },
	["@lsp.type.escapeSequence"] = { link = "Special" },

	-- Plugins
	CmpItemAbbrMatch = { fg = c.white, bold = true }, -- editorSuggestWidget.highlightForeground
	CmpItemAbbrMatchFuzzy = { link = "CmpItemAbbrMatch" },
	MiniPickMatchCurrent = selected,
	IblIndent = { fg = c.line }, -- editorIndentGuide.background1
	MiniIndentscopeSymbol = { fg = c.muted }, -- editorIndentGuide.activeBackground1
	GitSignsAdd = { fg = c.green }, -- editorGutter.*Background
	GitSignsChange = { fg = c.muted },
	GitSignsDelete = { fg = c.red },
	GitSignsAddInline = { link = "DiffNewText" },
	GitSignsChangeInline = { link = "DiffNewText" },
	GitSignsDeletePreview = { link = "DiffOldLine" },
	GitSignsDeleteVirtLn = { link = "DiffOldLine" },
	GitSignsDeleteInline = { link = "DiffOldText" },
	GitSignsDeleteVirtLnInLine = { link = "DiffOldText" },
	RenderMarkdownCode = { bg = c.code_bg },
	RenderMarkdownCodeInline = { fg = c.green, bg = c.code_bg },
}
-- render-markdown links heading backgrounds to unrelated diff groups; the theme's headings are plain bold text.
for level = 1, 6 do
	groups["RenderMarkdownH" .. level .. "Bg"] = { bg = c.line }
end

for name, spec in pairs(groups) do
	vim.api.nvim_set_hl(0, name, spec)
end

-- terminal.ansi* from the VS Code theme, in ANSI order
local ansi = {
	"#2b2b2b", c.red, c.green, c.amber, c.blue, c.violet, c.blue, c.soft,
	"#808080", c.red, c.green, c.amber, c.blue, c.violet, c.blue, c.white,
}
for i, color in ipairs(ansi) do
	vim.g["terminal_color_" .. (i - 1)] = color
end
