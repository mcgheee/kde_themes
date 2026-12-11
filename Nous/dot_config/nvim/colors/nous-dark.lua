-- Nous Dark for Neovim, based on ../ghostty/themes/NousDark in the Nous dotfiles.
vim.o.background = "dark"
vim.cmd("highlight clear")
vim.g.colors_name = "nous-dark"

local ansi = {
  "#484f58", "#ff7b72", "#3fb950", "#d29922", "#58a6ff", "#bc8cff", "#39c5cf", "#b1bac4",
  "#6e7681", "#ffa198", "#56d364", "#e3b341", "#79c0ff", "#d2a8ff", "#56d4dd", "#ffffff",
}
local c = {
  bg = "#1c2025", fg = "#e6edf3",
  accent = "#0053fd", cream = "#ffe6cb", selection_fg = "#fcfcfc", navy = "#1540b1",
  -- Extra UI shades: brighter muted text and low-saturation surface tints.
  panel = "#14181d", float = "#222830", line = "#272e37", muted = "#8b949e",
  border = ansi[1], subtle = ansi[8],
  red = ansi[2], coral = ansi[10], green = ansi[11], gold = ansi[12],
  blue = ansi[5], sky = ansi[13], purple = ansi[14], cyan = ansi[15],
  diff_add = "#1b3428", diff_change = "#203247", diff_delete = "#3d262c", diff_text = "#254774",
}

local groups = {
  -- Editor surfaces and navigation
  Normal = { fg = c.fg, bg = c.bg },
  NormalFloat = { fg = c.fg, bg = c.float },
  FloatBorder = { fg = c.muted, bg = c.float },
  FloatTitle = { fg = c.cream, bg = c.float, bold = true },
  Cursor = { fg = c.cream, bg = c.accent },
  TermCursorNC = { fg = c.bg, bg = c.muted },
  CursorLine = { bg = c.line },
  CursorLineNr = { fg = c.cream, bold = true },
  ColorColumn = { bg = c.line },
  Visual = { fg = c.selection_fg, bg = c.accent },
  WinSeparator = { fg = c.border },
  LineNr = { fg = c.muted },
  SignColumn = { fg = c.muted, bg = c.bg },
  Folded = { fg = c.subtle, bg = c.line, italic = true },
  NonText = { fg = c.border },
  SpecialKey = { fg = c.muted },
  Directory = { fg = c.sky, bold = true },
  Title = { fg = c.cream, bold = true },
  StatusLine = { fg = c.fg, bg = c.panel, bold = true },
  StatusLineNC = { fg = c.muted, bg = c.panel },
  WinBar = { fg = c.fg, bg = c.float, bold = true },
  WinBarNC = { fg = c.muted, bg = c.float },
  TabLine = { fg = c.subtle, bg = c.float },
  TabLineSel = { fg = c.cream, bg = c.navy, bold = true },
  TabLineFill = { bg = c.panel },
  Pmenu = { fg = c.fg, bg = c.float },
  PmenuSel = { fg = c.selection_fg, bg = c.navy },
  PmenuMatch = { fg = c.sky, bold = true },
  PmenuMatchSel = { fg = c.cream, bold = true },
  PmenuExtra = { fg = c.subtle, bg = c.float },
  PmenuSbar = { bg = c.panel },
  PmenuThumb = { bg = c.muted },
  Search = { fg = c.bg, bg = c.gold },
  IncSearch = { fg = c.bg, bg = c.cream, bold = true },
  Substitute = { fg = c.bg, bg = c.coral },
  MatchParen = { fg = c.cream, bg = c.navy, bold = true },
  QuickFixLine = { bg = c.diff_text },
  ErrorMsg = { fg = c.red, bold = true },
  WarningMsg = { fg = c.gold, bold = true },
  MoreMsg = { fg = c.green },
  Question = { fg = c.cyan, bold = true },

  -- Syntax and markup
  Comment = { fg = c.muted, italic = true },
  String = { fg = c.green },
  Constant = { fg = c.coral },
  Number = { fg = c.gold },
  Identifier = { fg = c.fg },
  Function = { fg = c.sky },
  Statement = { fg = c.purple },
  Operator = { fg = c.cyan },
  PreProc = { fg = c.purple },
  Type = { fg = c.cyan },
  Special = { fg = c.coral },
  Delimiter = { fg = c.subtle },
  Underlined = { fg = c.sky, underline = true },
  Error = { fg = c.red },
  Todo = { fg = c.bg, bg = c.gold, bold = true },
  ["@variable.parameter"] = { fg = c.cream },
  ["@markup.strong"] = { bold = true },
  ["@markup.italic"] = { italic = true },
  ["@markup.strikethrough"] = { strikethrough = true },
  ["@markup.underline"] = { underline = true },

  -- References, spell checking and diffs
  LspInlayHint = { fg = c.muted, bg = c.line, italic = true },
  LspReferenceText = { bg = c.diff_change },
  LspReferenceWrite = { bg = c.diff_text },
  LspSignatureActiveParameter = { fg = c.cream, bold = true },
  DiagnosticDeprecated = { strikethrough = true },
  DiagnosticUnnecessary = { fg = c.muted },
  SpellBad = { sp = c.red, undercurl = true },
  SpellCap = { sp = c.gold, undercurl = true },
  SpellLocal = { sp = c.cyan, undercurl = true },
  SpellRare = { sp = c.purple, undercurl = true },
  DiffAdd = { bg = c.diff_add },
  DiffChange = { bg = c.diff_change },
  DiffDelete = { fg = c.red, bg = c.diff_delete },
  DiffText = { bg = c.diff_text },
  Added = { fg = c.green },
  Changed = { fg = c.gold },
  Removed = { fg = c.red },
}

local links = {
  -- Secondary UI and traditional syntax groups
  NormalNC = "Normal", FloatFooter = "FloatTitle",
  CursorIM = "Cursor", lCursor = "Cursor", TermCursor = "Cursor",
  CursorColumn = "CursorLine", CursorLineSign = "SignColumn", CursorLineFold = "FoldColumn",
  LineNrAbove = "LineNr", LineNrBelow = "LineNr", FoldColumn = "LineNr",
  Conceal = "Comment", EndOfBuffer = "NonText", Whitespace = "NonText", VertSplit = "WinSeparator",
  VisualNOS = "Visual", CurSearch = "IncSearch", ModeMsg = "MoreMsg",
  PmenuKind = "PmenuExtra", PmenuKindSel = "PmenuSel", PmenuExtraSel = "PmenuSel", WildMenu = "PmenuSel",
  Character = "String", Boolean = "Constant", Float = "Number",
  Conditional = "Statement", Repeat = "Statement", Label = "Statement", Keyword = "Statement", Exception = "Statement",
  Include = "PreProc", Define = "PreProc", Macro = "PreProc", PreCondit = "PreProc",
  StorageClass = "Type", Structure = "Type", Typedef = "Type", SpecialChar = "Special",
  SpecialComment = "Comment", Tag = "Special", Debug = "Special",

  -- Tree-sitter and LSP semantic tokens
  ["@variable"] = "Identifier", ["@variable.builtin"] = "Special", ["@variable.member"] = "Identifier",
  ["@constant"] = "Constant", ["@constant.builtin"] = "Constant", ["@constant.macro"] = "Macro",
  ["@string"] = "String", ["@string.escape"] = "SpecialChar", ["@character"] = "Character",
  ["@boolean"] = "Boolean", ["@number"] = "Number", ["@number.float"] = "Float",
  ["@function"] = "Function", ["@function.call"] = "Function", ["@function.builtin"] = "Function",
  ["@function.method"] = "Function", ["@function.method.call"] = "Function", ["@function.macro"] = "Macro",
  ["@constructor"] = "Type", ["@module"] = "Type", ["@type"] = "Type", ["@property"] = "Identifier",
  ["@attribute"] = "Special", ["@keyword"] = "Keyword", ["@keyword.operator"] = "Operator",
  ["@keyword.directive"] = "PreProc", ["@keyword.import"] = "Include", ["@operator"] = "Operator",
  ["@punctuation"] = "Delimiter", ["@punctuation.special"] = "Special",
  ["@comment"] = "Comment", ["@comment.error"] = "DiagnosticError", ["@comment.warning"] = "DiagnosticWarn",
  ["@comment.note"] = "DiagnosticInfo", ["@comment.todo"] = "Todo",
  ["@markup.heading"] = "Title", ["@markup.link"] = "Underlined", ["@markup.link.url"] = "Underlined",
  ["@markup.raw"] = "String", ["@markup.list"] = "Operator",
  ["@tag"] = "Tag", ["@tag.attribute"] = "Identifier", ["@tag.delimiter"] = "Delimiter",
  ["@diff.plus"] = "Added", ["@diff.minus"] = "Removed", ["@diff.delta"] = "Changed",
  ["@lsp.type.parameter"] = "@variable.parameter", ["@lsp.type.enumMember"] = "Constant",
  ["@lsp.type.namespace"] = "Type", ["@lsp.type.decorator"] = "Special",
  ["@lsp.mod.deprecated"] = "DiagnosticDeprecated",
  LspReferenceRead = "LspReferenceText", LspReferenceTarget = "LspReferenceWrite",
  LspCodeLens = "Comment", LspCodeLensSeparator = "LspCodeLens",

  -- Common plugins; these links do not require the plugins to be installed.
  GitSignsAdd = "Added", GitSignsChange = "Changed", GitSignsDelete = "Removed",
  TelescopeNormal = "NormalFloat", TelescopeBorder = "FloatBorder", TelescopeSelection = "PmenuSel",
  TelescopeMatching = "PmenuMatch", TelescopePromptPrefix = "Function",
  BlinkCmpMenu = "Pmenu", BlinkCmpMenuSelection = "PmenuSel", BlinkCmpLabelMatch = "PmenuMatch",
  BlinkCmpDoc = "NormalFloat", BlinkCmpDocBorder = "FloatBorder",
  CmpItemAbbrMatch = "PmenuMatch", CmpItemAbbrMatchFuzzy = "PmenuMatch", CmpItemAbbrDeprecated = "DiagnosticDeprecated",
  SnacksPickerNormal = "NormalFloat", SnacksPickerBorder = "FloatBorder",
  SnacksPickerMatch = "PmenuMatch", SnacksPickerListCursorLine = "PmenuSel",
}

local hl = vim.api.nvim_set_hl
for name, attrs in pairs(groups) do
  hl(0, name, attrs)
end
for name, target in pairs(links) do
  hl(0, name, { link = target })
end

for severity, color in pairs({ Error = c.red, Warn = c.gold, Info = c.blue, Hint = c.cyan, Ok = c.green }) do
  local base = "Diagnostic" .. severity
  hl(0, base, { fg = color })
  hl(0, "DiagnosticUnderline" .. severity, { sp = color, undercurl = true })
  for _, kind in ipairs({ "Sign", "Floating", "VirtualText", "VirtualLines" }) do
    hl(0, "Diagnostic" .. kind .. severity, { link = base })
  end
end

for i, color in ipairs(ansi) do
  vim.g["terminal_color_" .. (i - 1)] = color
end
