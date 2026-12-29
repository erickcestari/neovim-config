-- Port of VS Code's "Solarized Light+" (ryanolsonx.solarized, legacy light variant).
-- Syntax groups note the TextMate scope whose color they copy.
vim.cmd("highlight clear")
vim.g.colors_name = "solarized-light-plus"
vim.o.background = "light"

local c = {
	bg = "#fdf6e3", -- base3, editor.background
	bg_alt = "#eee8d5", -- base2: gutter, widgets, line highlight
	fg = "#657b83", -- base00, source
	base01 = "#586e75",
	base1 = "#93a1a1",
	sand = "#ddd6c1", -- borders, input background
	hover = "#ccc4b0", -- selection.background
	tab_inactive = "#d3cbb7",
	tabs_bg = "#d9d2c2",
	border = "#d3af86", -- focusBorder
	list_sel = "#dfca88", -- list.activeSelectionBackground
	list_sel_fg = "#6c6c6c",
	line_nr = "#9ca8a6",
	line_nr_active = "#6f7776",
	yellow = "#b58900",
	orange = "#cb4b16",
	red = "#dc322f",
	crimson = "#d30102",
	magenta = "#d33682",
	blue = "#268bd2",
	cyan = "#2aa198",
	green = "#859900",
	inserted = "#219186",
}

-- Highlights have no alpha, so VS Code's translucent colors are pre-blended onto the background.
local function blend(hex, alpha, base)
	base = base or c.bg
	local out = "#"
	for i = 2, 6, 2 do
		local fg = tonumber(hex:sub(i, i + 1), 16)
		local bg = tonumber(base:sub(i, i + 1), 16)
		out = out .. string.format("%02x", math.floor(fg * alpha + bg * (1 - alpha) + 0.5))
	end
	return out
end

-- VS Code's default diff editor colors; text highlights stack on top of the line color.
local diff_add = blend("#9bb955", 0.2)
local diff_del = blend("#ff0000", 0.2)
local diff_add_text = blend("#9ccc2c", 0x40 / 255, diff_add)
local diff_del_text = blend("#ff0000", 0.2, diff_del)

local groups = {
	-- Editor UI
	Normal = { fg = c.fg, bg = c.bg },
	NormalFloat = { fg = c.fg, bg = c.bg_alt },
	FloatBorder = { fg = c.border, bg = c.bg_alt },
	FloatTitle = { fg = c.base01, bg = c.bg_alt, bold = true },
	Cursor = { fg = c.bg, bg = c.fg },
	CursorLine = { bg = c.bg_alt },
	CursorColumn = { bg = c.bg_alt },
	ColorColumn = { bg = c.bg_alt },
	LineNr = { fg = c.line_nr, bg = c.bg_alt },
	CursorLineNr = { fg = c.line_nr_active, bg = c.bg_alt },
	SignColumn = { bg = c.bg_alt },
	FoldColumn = { fg = c.base1, bg = c.bg_alt },
	Folded = { fg = c.base1, bg = c.bg_alt },
	-- The editor's own selection (#eee8d5) would vanish inside floats, which share that color.
	Visual = { bg = c.hover },
	Search = { bg = blend("#ea5c00", 0x55 / 255) },
	CurSearch = { bg = "#a8ac94" },
	IncSearch = { link = "CurSearch" },
	Substitute = { link = "CurSearch" },
	MatchParen = { bg = blend("#006400", 0x1a / 255), bold = true },
	NonText = { fg = c.base1 },
	EndOfBuffer = { fg = c.bg },
	Whitespace = { fg = blend(c.base01, 0.5) },
	Conceal = { fg = c.base1 },
	Directory = { fg = c.blue },
	Title = { fg = c.blue, bold = true },
	Question = { fg = c.green },
	MoreMsg = { fg = c.green },
	ModeMsg = { fg = c.base01, bold = true },
	ErrorMsg = { fg = c.red },
	WarningMsg = { fg = c.yellow },
	WinSeparator = { fg = c.sand },
	StatusLine = { fg = c.base01, bg = c.bg_alt },
	StatusLineNC = { fg = c.base1, bg = c.bg_alt },
	TabLine = { fg = c.base01, bg = c.tab_inactive },
	TabLineFill = { bg = c.tabs_bg },
	TabLineSel = { fg = c.base01, bg = c.bg },
	Pmenu = { fg = c.fg, bg = c.bg_alt },
	PmenuSel = { fg = c.list_sel_fg, bg = c.list_sel },
	PmenuSbar = { bg = c.sand },
	PmenuThumb = { bg = c.hover },
	PmenuMatch = { fg = c.yellow, bold = true },
	PmenuMatchSel = { fg = c.list_sel_fg, bg = c.list_sel, bold = true },
	QuickFixLine = { bg = c.list_sel },
	SpellBad = { undercurl = true, sp = c.red },
	SpellCap = { undercurl = true, sp = c.yellow },
	SpellRare = { undercurl = true, sp = c.magenta },
	SpellLocal = { undercurl = true, sp = c.cyan },

	-- Diff and git
	DiffAdd = { bg = diff_add },
	DiffChange = { bg = blend(c.yellow, 0.15) },
	DiffDelete = { fg = blend("#222222", 0.2) }, -- filler lines, drawn with fillchars diff
	DiffText = { bg = blend(c.yellow, 0.3) },
	-- Old/new sides of a side-by-side diff, applied per window by the diffview hook
	DiffOldLine = { bg = diff_del },
	DiffOldText = { bg = diff_del_text },
	DiffNewText = { bg = diff_add_text },
	Added = { fg = c.inserted },
	Changed = { fg = c.orange },
	Removed = { fg = c.red },

	-- Diagnostics
	DiagnosticError = { fg = c.red },
	DiagnosticWarn = { fg = c.yellow },
	DiagnosticInfo = { fg = c.blue },
	DiagnosticHint = { fg = c.cyan },
	DiagnosticOk = { fg = c.green },
	DiagnosticUnderlineError = { undercurl = true, sp = c.red },
	DiagnosticUnderlineWarn = { undercurl = true, sp = c.yellow },
	DiagnosticUnderlineInfo = { undercurl = true, sp = c.blue },
	DiagnosticUnderlineHint = { undercurl = true, sp = c.cyan },
	DiagnosticUnderlineOk = { undercurl = true, sp = c.green },

	-- Syntax
	Comment = { fg = c.base1, italic = true }, -- comment
	Constant = { fg = c.orange }, -- constant.other
	String = { fg = c.cyan }, -- string
	Character = { fg = c.cyan },
	Number = { fg = c.magenta }, -- constant.numeric
	Boolean = { fg = c.yellow }, -- constant.language
	Identifier = { fg = c.fg }, -- variable.other
	Function = { fg = c.fg }, -- entity.name.function
	Statement = { fg = c.green }, -- keyword
	Operator = { fg = c.green }, -- keyword.operator
	PreProc = { fg = c.yellow }, -- meta.preprocessor
	Include = { fg = c.orange }, -- keyword.control.import
	Type = { fg = c.yellow }, -- entity.name.type
	StorageClass = { fg = c.green }, -- storage.modifier
	Structure = { fg = c.blue }, -- storage.type
	Special = { fg = c.orange }, -- constant.character.escape
	Delimiter = { fg = c.fg },
	Tag = { fg = c.blue }, -- entity.name.tag
	Underlined = { fg = c.blue, underline = true },
	Error = { fg = c.red },
	Todo = { fg = c.magenta, bold = true },

	-- Treesitter: only captures whose default link lands on the wrong color
	["@variable"] = { fg = c.fg },
	["@variable.builtin"] = { fg = c.blue }, -- variable.language
	["@constant.builtin"] = { fg = c.yellow }, -- constant.language
	["@module"] = { fg = c.fg },
	["@function.builtin"] = { fg = c.blue }, -- support.function
	["@function.macro"] = { link = "Function" },
	["@constructor"] = { link = "Type" },
	["@constructor.lua"] = { link = "Delimiter" }, -- Lua tags table braces as constructors
	["@keyword.import"] = { link = "Include" },
	["@keyword.type"] = { link = "Structure" },
	["@keyword.modifier"] = { link = "StorageClass" },
	["@type.builtin"] = { fg = c.yellow }, -- support.type.primitive
	["@string.regexp"] = { fg = c.crimson }, -- string.regexp
	["@punctuation.special"] = { link = "Delimiter" },
	["@tag.attribute"] = { fg = c.base1 }, -- entity.other.attribute-name
	["@tag.delimiter"] = { fg = c.base1 }, -- punctuation.definition.tag
	["@markup.strong"] = { fg = c.magenta, bold = true }, -- markup.bold
	["@markup.italic"] = { fg = c.magenta, italic = true }, -- markup.italic
	["@markup.raw"] = { fg = c.cyan }, -- markup.inline.raw
	["@markup.quote"] = { fg = c.green }, -- markup.quote
	["@markup.list"] = { fg = c.yellow }, -- markup.list

	-- LSP semantic tokens
	["@lsp.type.macro"] = { link = "@function.macro" },
	["@lsp.type.builtinType"] = { link = "@type.builtin" },
	["@lsp.type.selfKeyword"] = { link = "@variable.builtin" },

	-- Plugins
	CmpItemAbbrMatch = { fg = c.yellow, bold = true }, -- list.highlightForeground
	CmpItemAbbrMatchFuzzy = { link = "CmpItemAbbrMatch" },
	MiniPickMatchCurrent = { fg = c.list_sel_fg, bg = c.list_sel },
	IblIndent = { fg = "#bdbdbd" }, -- a notch darker than VS Code's editorIndentGuide.background1 (#d3d3d3)
	MiniIndentscopeSymbol = { fg = "#939393" }, -- editorIndentGuide.activeBackground1
	GitSignsAdd = { fg = "#48985d" }, -- editorGutter.*Background (VS Code defaults)
	GitSignsChange = { fg = "#2090d3" },
	GitSignsDelete = { fg = "#e51400" },
	GitSignsAddInline = { link = "DiffNewText" },
	GitSignsChangeInline = { link = "DiffNewText" },
	GitSignsDeletePreview = { link = "DiffOldLine" },
	GitSignsDeleteVirtLn = { link = "DiffOldLine" },
	GitSignsDeleteInline = { link = "DiffOldText" },
	GitSignsDeleteVirtLnInLine = { link = "DiffOldText" },
}
-- render-markdown links heading backgrounds to unrelated diff groups; tint them all like the theme's blue headings.
for level = 1, 6 do
	groups["RenderMarkdownH" .. level .. "Bg"] = { bg = blend(c.blue, 0.12) }
end

for name, spec in pairs(groups) do
	vim.api.nvim_set_hl(0, name, spec)
end

-- terminal.ansi* from the VS Code theme, in ANSI order
local ansi = {
	"#657b83", "#dc322f", "#859900", "#b58900", "#268bd2", "#d33682", "#2aa198", "#eee8d5",
	"#657b83", "#cb4b16", "#859900", "#657b83", "#839496", "#6c71c4", "#93a1a1", "#eee8d5",
}
for i, color in ipairs(ansi) do
	vim.g["terminal_color_" .. (i - 1)] = color
end
