-- Sonokai Custom para Neovim (convertido desde Zed)
vim.cmd("highlight clear")
if vim.fn.exists("syntax_on") then
  vim.cmd("syntax reset")
end

vim.o.background = "dark"
vim.o.termguicolors = true
vim.g.colors_name = "sonokai_custom"

local c = {
  bg           = "#181B1C",
  bg_elevated  = "#1F2324",
  bg_bar       = "#1C2021",
  bg_float     = "#222427",
  bg_line      = "#1E2124",
  bg_element   = "#292B30",
  bg_hover     = "#2D3038",
  bg_active    = "#383C45",
  bg_selection = "#2B3726", -- #9ED0723d mezclado sobre #181B1C
  bg_read      = "#25373F",
  bg_write     = "#2E3644",

  border       = "#2C3032",
  border_focus = "#9ED072",

  fg           = "#E2E2E3",
  fg_muted     = "#98A1A6",
  fg_dim       = "#595F6F",
  fg_linenr    = "#6E737D",
  fg_linenr_ac = "#E1E1E4",

  red          = "#FF5B51",
  red_kw       = "#FF5A58",
  red_bg       = "#3B1E1E",
  green        = "#9ED072",
  green_bg     = "#394634",
  green_cursor = "#A6E070",
  yellow       = "#F0A737",
  yellow_fn    = "#FAB041",
  yellow_attr  = "#F2B557",
  yellow_bold  = "#DBA24D",
  yellow_bg    = "#4E432F",
  orange       = "#FF8E5B",
  orange_var   = "#FF974D",
  orange_esc   = "#F78054",
  blue         = "#10ACCF",
  blue_macro   = "#3CB0E6",
  blue_uri     = "#4C88F4",
  blue_iface   = "#7798D1",
  blue_builtin = "#8090D1",
  blue_bg      = "#1A2A30",
  cyan         = "#8DD0B6",
  teal         = "#54B384",
  teal_preproc = "#6DA1AB",
  purple       = "#B39DF3",
  purple_num   = "#B0A1FF",

  comment      = "#6C7175",
  comment_doc  = "#888B8C",
  string       = "#C4B99D",
  variable     = "#BBBDBF",
  property     = "#D6D4D0",
  constant     = "#D1D4E0",
  constant_bg  = "#24272D",
  namespace    = "#C5C7C8",
  search       = "#0BC9DE",
  search_cur   = "#FF4040",
}

local set = vim.api.nvim_set_hl

local highlights = {
  -- Interfaz base
  Normal         = { fg = c.fg, bg = c.bg },
  NormalNC       = { fg = c.fg, bg = c.bg },
  NormalFloat    = { fg = c.fg, bg = c.bg_float },
  FloatBorder    = { fg = c.border_focus, bg = c.bg_float },
  SignColumn     = { fg = c.fg_linenr, bg = c.bg },
  CursorLine     = { bg = c.bg_line },
  CursorColumn   = { bg = c.bg_line },
  ColorColumn    = { bg = c.bg_elevated },
  LineNr         = { fg = c.fg_linenr, bg = c.bg },
  CursorLineNr   = { fg = c.fg_linenr_ac, bg = c.bg_line, bold = true },
  Cursor         = { fg = c.bg, bg = c.green_cursor },
  Visual         = { bg = c.bg_selection },
  VisualNOS      = { bg = c.bg_selection },
  Search         = { fg = c.bg, bg = c.search },
  IncSearch      = { fg = c.bg, bg = c.search_cur, bold = true },
  CurSearch      = { fg = c.bg, bg = c.search_cur, bold = true },
  MatchParen     = { fg = c.yellow_fn, bg = c.bg_active, bold = true },
  NonText        = { fg = c.fg_dim },
  Whitespace     = { fg = c.fg_dim },
  EndOfBuffer    = { fg = c.bg },
  VertSplit      = { fg = c.border },
  WinSeparator   = { fg = c.border },
  StatusLine     = { fg = c.fg, bg = c.bg_bar },
  StatusLineNC   = { fg = c.fg_muted, bg = c.bg_elevated },
  TabLine        = { fg = c.fg_muted, bg = c.bg_elevated },
  TabLineFill    = { bg = c.bg_elevated },
  TabLineSel     = { fg = c.fg, bg = c.bg, bold = true },
  Pmenu          = { fg = c.fg, bg = c.bg_float },
  PmenuSel       = { fg = c.fg, bg = c.bg_active },
  PmenuSbar      = { bg = c.bg_elevated },
  PmenuThumb     = { bg = c.bg_active },
  Folded         = { fg = c.fg_muted, bg = c.bg_element },
  Directory      = { fg = c.blue },
  Title          = { fg = c.fg, bold = true },
  ErrorMsg       = { fg = c.red },
  WarningMsg     = { fg = c.yellow },

  -- Diagnósticos LSP
  DiagnosticError          = { fg = c.red },
  DiagnosticWarn           = { fg = c.yellow },
  DiagnosticInfo           = { fg = c.blue },
  DiagnosticHint           = { fg = c.blue },
  DiagnosticUnderlineError = { undercurl = true, sp = c.red },
  DiagnosticUnderlineWarn  = { undercurl = true, sp = c.yellow },
  DiagnosticUnderlineInfo  = { undercurl = true, sp = c.blue },
  DiagnosticUnderlineHint  = { undercurl = true, sp = c.blue },
  LspReferenceText         = { bg = c.bg_read },
  LspReferenceRead         = { bg = c.bg_read },
  LspReferenceWrite        = { bg = c.bg_write },

  -- Diff y GitSigns
  DiffAdd        = { bg = c.green_bg },
  DiffChange     = { bg = c.yellow_bg },
  DiffDelete     = { fg = c.red, bg = c.red_bg },
  DiffText       = { bg = c.blue_bg },
  GitSignsAdd    = { fg = c.green },
  GitSignsChange = { fg = c.yellow },
  GitSignsDelete = { fg = c.red },

  -- Sintaxis clásica de Vim
  Comment        = { fg = c.comment },
  Constant       = { fg = c.constant, bg = c.constant_bg },
  String         = { fg = c.string },
  Character      = { fg = c.string },
  Number         = { fg = c.purple_num },
  Boolean        = { fg = c.purple_num },
  Float          = { fg = c.purple_num },
  Identifier     = { fg = c.variable },
  Function       = { fg = c.yellow_fn },
  Statement      = { fg = c.red_kw },
  Conditional    = { fg = c.red_kw },
  Repeat         = { fg = c.red_kw },
  Label          = { fg = c.yellow },
  Operator       = { fg = c.fg },
  Keyword        = { fg = c.red_kw },
  Exception      = { fg = c.red_kw },
  PreProc        = { fg = c.teal_preproc },
  Include        = { fg = c.red_kw },
  Define         = { fg = c.teal_preproc },
  Macro          = { fg = c.blue_macro },
  Type           = { fg = c.teal },
  StorageClass   = { fg = c.red_kw },
  Structure      = { fg = c.teal },
  Typedef        = { fg = c.teal },
  Special        = { fg = c.orange },
  SpecialChar    = { fg = c.orange_esc },
  Delimiter      = { fg = c.fg },
  Underlined     = { fg = c.blue, underline = true },
  Error          = { fg = c.red },
  Todo           = { fg = c.red_kw, bold = true },

  -- Treesitter
  ["@comment"]               = { fg = c.comment },
  ["@comment.documentation"] = { fg = c.comment_doc },
  ["@keyword"]               = { fg = c.red_kw },
  ["@keyword.directive"]     = { fg = c.teal_preproc },
  ["@operator"]              = { fg = c.fg },
  ["@punctuation.bracket"]   = { fg = c.constant },
  ["@punctuation.delimiter"] = { fg = c.fg },
  ["@punctuation.special"]   = { fg = c.constant, bg = c.constant_bg },
  ["@string"]                = { fg = c.string },
  ["@string.escape"]         = { fg = c.orange_esc },
  ["@string.regexp"]         = { fg = c.blue_uri },
  ["@string.special.symbol"] = { fg = c.orange },
  ["@number"]                = { fg = c.purple_num },
  ["@boolean"]               = { fg = c.purple_num },
  ["@constant"]              = { fg = c.constant, bg = c.constant_bg },
  ["@function"]              = { fg = c.yellow_fn },
  ["@function.method"]       = { fg = c.green },
  ["@function.method.call"]  = { fg = c.green },
  ["@function.builtin"]      = { fg = c.blue_macro },
  ["@function.macro"]        = { fg = c.blue_macro },
  ["@constructor"]           = { fg = c.blue_iface },
  ["@type"]                  = { fg = c.teal },
  ["@type.builtin"]          = { fg = c.blue_builtin },
  ["@module"]                = { fg = c.namespace },
  ["@variable"]              = { fg = c.variable },
  ["@variable.parameter"]    = { fg = c.variable },
  ["@variable.builtin"]      = { fg = c.orange_var },
  ["@property"]              = { fg = c.property },
  ["@property.json"]         = { fg = c.orange },
  ["@attribute"]             = { fg = c.yellow_attr },
  ["@tag"]                   = { fg = c.yellow },
  ["@tag.attribute"]         = { fg = c.yellow_attr },
  ["@label"]                 = { fg = c.yellow },

  -- Markdown (Treesitter)
  ["@markup.heading"]        = { fg = c.red_kw, bold = true },
  ["@markup.italic"]         = { fg = c.purple, italic = true },
  ["@markup.strong"]         = { fg = c.yellow_bold, bold = true },
  ["@markup.raw"]            = { fg = "#89B068" },
  ["@markup.strikethrough"]  = { fg = "#7F8490", strikethrough = true },
  ["@markup.list"]           = { fg = c.green },
  ["@markup.link.label"]     = { fg = c.blue, italic = true },
  ["@markup.link.url"]       = { fg = c.blue_uri },

  -- Tokens semánticos LSP
  ["@lsp.type.function"]     = { fg = c.yellow_fn },
  ["@lsp.type.method"]       = { fg = c.green },
  ["@lsp.type.macro"]        = { fg = c.blue_macro },
  ["@lsp.type.type"]         = { fg = c.teal },
  ["@lsp.type.interface"]    = { fg = c.blue_iface },
  ["@lsp.type.enum"]         = { fg = c.blue_iface },
  ["@lsp.type.enumMember"]   = { fg = c.teal_preproc },
  ["@lsp.type.namespace"]    = { fg = c.namespace },
  ["@lsp.type.property"]     = { fg = c.property },
  ["@lsp.type.variable"]     = { fg = c.variable },
  ["@lsp.type.decorator"]    = { fg = c.yellow_attr },
  ["@lsp.type.lifetime"]     = { fg = c.yellow_attr },
}

for group, opts in pairs(highlights) do
  set(0, group, opts)
end

-- Colores ANSI del terminal integrado
vim.g.terminal_color_0  = "#181819"
vim.g.terminal_color_1  = "#FF5B51"
vim.g.terminal_color_2  = "#9ED072"
vim.g.terminal_color_3  = "#F0A737"
vim.g.terminal_color_4  = "#10ACCF"
vim.g.terminal_color_5  = "#B39DF3"
vim.g.terminal_color_6  = "#8DD0B6"
vim.g.terminal_color_7  = "#E1E1E4"
vim.g.terminal_color_8  = "#7F8490"
vim.g.terminal_color_9  = "#CC3A30"
vim.g.terminal_color_10 = "#6BA348"
vim.g.terminal_color_11 = "#C07A10"
vim.g.terminal_color_12 = "#0D7A96"
vim.g.terminal_color_13 = "#7B68C0"
vim.g.terminal_color_14 = "#5A9E82"
vim.g.terminal_color_15 = "#FAFAFA"
