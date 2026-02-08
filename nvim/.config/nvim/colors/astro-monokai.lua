-- Limpiar highlights previos
vim.cmd("highlight clear")
if vim.fn.exists("syntax_on") then
  vim.cmd("syntax reset")
end

vim.o.termguicolors = true
vim.g.colors_name = "astro-monokai"

-- Paleta extraída del JSON (sin alpha)
local colors = {
  -- Backgrounds y UI base
  bg0          = "#191919",
  bg1          = "#1c1c1c",
  bg2          = "#131317",
  
  -- Foregrounds principales
  fg0          = "#9898A2",
  fg1          = "#686974",
  fg2          = "#43444D",
  
  -- Paleta de sintaxis
  purple       = "#855C8D",
  cyan         = "#578FA4",
  sky          = "#4F76A1",
  blue         = "#374D65",
  red          = "#BE3F48",
  yellow       = "#879A3B",
  pink         = "#9898A2",
  
  -- UI elements (sin alpha, mezclados con bg)
  selection    = "#24242e",
  selection_hl = "#34343f",
  border       = "#27272f",
  cursor       = "#BE3F48",
}

-- Mapeo de highlight groups
local groups = {
  -- === Editor base ===
  Normal       = { fg = colors.fg0, bg = colors.bg0 },
  NormalFloat  = { fg = colors.fg0, bg = colors.bg1 },
  NormalNC     = { fg = colors.fg0, bg = colors.bg0 },
  
  -- Cursor y línea actual
  Cursor       = { fg = colors.fg0, bg = colors.cursor },
  CursorLine   = { bg = colors.selection },
  CursorLineNr = { fg = colors.fg0 },
  LineNr       = { fg = colors.fg1 },
  
  -- Selección y búsqueda
  Visual       = { bg = colors.selection },
  Search       = { bg = colors.selection_hl },
  IncSearch    = { bg = colors.selection_hl },
  
  -- UI elements
  Pmenu        = { fg = colors.fg1, bg = colors.bg1 },
  PmenuSel     = { fg = colors.fg0, bg = colors.selection },
  PmenuSbar    = { bg = colors.bg1 },
  PmenuThumb   = { bg = colors.selection },
  
  StatusLine   = { fg = colors.fg1, bg = colors.bg0 },
  StatusLineNC = { fg = colors.fg1, bg = colors.bg0 },
  TabLine      = { fg = colors.fg1, bg = colors.bg0 },
  TabLineFill  = { bg = colors.bg0 },
  TabLineSel   = { fg = colors.fg0, bg = colors.selection },
  
  VertSplit    = { fg = colors.border },
  WinSeparator = { fg = colors.border },
  
  -- === Syntax (mapeado desde tokenColors) ===
  Comment      = { fg = colors.fg1, italic = true },
  
  Constant     = { fg = colors.purple },
  String       = { fg = colors.yellow },
  Number       = { fg = colors.cyan },
  Boolean      = { fg = colors.cyan },
  Float        = { fg = colors.cyan },
  
  Identifier   = { fg = colors.cyan, italic = true },
  Function     = { fg = colors.cyan, italic = true },
  
  Statement    = { fg = colors.purple },
  Keyword      = { fg = colors.purple },
  Operator     = { fg = colors.purple },
  
  Type         = { fg = colors.sky },
  StorageClass = { fg = colors.purple },
  Structure    = { fg = colors.blue },
  
  Special      = { fg = colors.cyan },
  SpecialChar  = { fg = colors.cyan },
  Tag          = { fg = colors.blue },
  Delimiter    = { fg = colors.fg1 },
  
  Error        = { fg = colors.pink },
  Todo         = { fg = colors.cyan, bold = true },
  
  -- === Treesitter ===
  ["@comment"]               = { link = "Comment" },
  ["@constant"]              = { link = "Constant" },
  ["@constant.builtin"]      = { fg = colors.pink },
  ["@string"]                = { link = "String" },
  ["@number"]                = { link = "Number" },
  ["@boolean"]               = { link = "Boolean" },
  ["@module"]                = { fg = colors.pink },
  ["@constructor"]           = { fg = colors.purple },
  
  ["@function"]              = { link = "Function" },
  ["@function.builtin"]      = { fg = colors.cyan, italic = true },
  ["@function.call"]         = { fg = colors.cyan, italic = true },
  ["@function.method.call"]         = { fg = colors.cyan, italic = true },
  ["@function.export"]       = { fg = colors.pink },
  ["@variable.export"]      = { fg = colors.pink },
  
  ["@keyword"]               = { link = "Keyword" },
  ["@keyword.function"]      = { fg = colors.purple },
  ["@keyword.operator"]      = { fg = colors.purple },
  
  ["@variable"]              = { fg = colors.pink, italic = true },
  ["@variable.builtin"]      = { fg = colors.pink },
  ["@variable.parameter"]    = { fg = colors.red },
  
  ["@type"]                  = { link = "Type" },
  ["@type.builtin"]          = { fg = colors.pink },
  
  ["@tag"]                   = { fg = colors.blue },
  ["@tag.attribute"]         = { fg = colors.red, italic = true },
  ["@tag.delimiter"]         = { fg = colors.fg2 },
  
  ["@punctuation.delimiter"] = { fg = colors.pink },
  ["@punctuation.bracket"]   = { fg = colors.pink },
  ["@punctuation.special"]   = { fg = colors.blue },
  
  ["@operator"]              = { fg = colors.purple },
  ["@property"]              = { fg = colors.fg0 },
  
  -- === LSP Diagnostics ===
  DiagnosticError = { fg = colors.pink },
  DiagnosticWarn  = { fg = colors.yellow },
  DiagnosticInfo  = { fg = colors.blue },
  DiagnosticHint  = { fg = colors.fg1 },
  
  -- Git signs
  DiffAdd     = { fg = colors.blue },
  DiffChange  = { fg = colors.cyan },
  DiffDelete  = { fg = colors.pink },
  DiffText    = { fg = colors.yellow },
}

-- Aplicar todos los highlight groups
for group, opts in pairs(groups) do
  vim.api.nvim_set_hl(0, group, opts)
end


-- Desactivar cursivas y fondo transparente
for group, opts in pairs(groups) do
  if opts.italic then
    opts.italic = false
  end
  if opts.bg then
    opts.bg = nil  -- o opts.bg = "NONE"
  end
  vim.api.nvim_set_hl(0, group, opts)
end
