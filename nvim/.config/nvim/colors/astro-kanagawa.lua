-- Limpiar highlights previos
vim.cmd("highlight clear")
if vim.fn.exists("syntax_on") == 1 then
  vim.cmd("syntax reset")
end

vim.o.termguicolors = true
vim.g.colors_name = "astro-kanagawa"

-- Paleta extraída del JSON (sin alpha)
local colors = {
  -- Backgrounds y UI base
  bg0          = "#191919",  -- editor.background
  bg1          = "#1c1c1c",
  bg2          = "#131317",

  -- Foregrounds principales
  fg0          = "#9898A2",  -- editor.foreground
  fg1          = "#686974",
  fg2          = "#43444D",

  -- Paleta de sintaxis (de tokenColors)
  purple       = "#957fb8",  -- keyword, constant
  cyan         = "#7e9cd8",  -- numeric, entity.name, variable
  blue         = "#ACAFFF",  -- types, tags, support
  gold         = "#e6c384",  -- attributes, params, cursor
  green        = "#97c565",  -- strings, property values
  pink         = "#dcd7ba",  -- invalid, support.function

  -- UI elements (sin alpha, aproximados)
  selection    = "#24242e",  -- aproximación de #817c9c26
  selection_hl = "#34343f",  -- aproximación de #817c9c4d
  border       = "#27272f",
  cursor       = "#e6c384",
}

-- Mapeo de highlight groups
local groups = {
  -- === Editor base ===
  Normal       = { fg = colors.fg0, bg = colors.bg0 },
  NormalFloat  = { fg = colors.fg0, bg = colors.bg1 },
  NormalNC     = { fg = colors.fg0, bg = colors.bg0 },

  -- Cursor y línea actual
  Cursor       = { fg = colors.bg0, bg = colors.cursor },
  CursorLine   = { bg = colors.selection },
  CursorLineNr = { fg = colors.fg0 },
  LineNr       = { fg = colors.fg1 },

  -- Selección y búsqueda
  Visual       = { bg = colors.selection },
  Search       = { bg = colors.selection_hl },
  IncSearch    = { bg = colors.selection_hl },

  -- Plegado / columnas
  SignColumn   = { bg = colors.bg0, fg = colors.fg1 },
  FoldColumn   = { bg = colors.bg0, fg = colors.fg1 },
  Folded       = { bg = colors.bg1, fg = colors.fg1 },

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
  Comment      = { fg = colors.fg1, italic = true },       -- scope: comment

  Constant     = { fg = colors.purple },                   -- scope: constant
  String       = { fg = colors.green },                    -- scope: string
  Number       = { fg = colors.cyan },                     -- scope: constant.numeric
  Boolean      = { fg = colors.cyan },                     -- scope: constant.language
  Float        = { fg = colors.cyan },

  Identifier   = { fg = colors.cyan, italic = true },      -- scope: variable
  Function     = { fg = colors.pink, italic = true },      -- scope: support.function

  Statement    = { fg = colors.purple },                   -- scope: keyword
  Keyword      = { fg = colors.purple },
  Operator     = { fg = colors.purple },

  Type         = { fg = colors.blue },                     -- scope: entity.name.type
  StorageClass = { fg = colors.purple },                   -- scope: storage.type
  Structure    = { fg = colors.blue },

  Special      = { fg = colors.cyan },
  SpecialChar  = { fg = colors.cyan },
  Tag          = { fg = colors.blue },                     -- scope: entity.name.tag
  Delimiter    = { fg = colors.fg1 },

  Error        = { fg = colors.pink },                     -- scope: invalid
  Todo         = { fg = colors.cyan, bold = true },

  -- === Treesitter ===
  ["@comment"]               = { link = "Comment" },
  ["@constant"]              = { link = "Constant" },
  ["@constant.builtin"]      = { fg = colors.cyan },
  ["@string"]                = { link = "String" },
  ["@number"]                = { link = "Number" },
  ["@boolean"]               = { link = "Boolean" },

  ["@function"]              = { link = "Function" },
  ["@function.builtin"]      = { fg = colors.pink, italic = true },
  ["@function.call"]         = { fg = colors.pink, italic = true },

  ["@keyword"]               = { link = "Keyword" },
  ["@keyword.function"]      = { fg = colors.purple },
  ["@keyword.operator"]      = { fg = colors.purple },

  ["@variable"]              = { fg = colors.cyan, italic = true },
  ["@variable.builtin"]      = { fg = colors.fg0 },
  ["@variable.parameter"]    = { fg = colors.gold },       -- scope: variable.parameter

  ["@type"]                  = { link = "Type" },
  ["@type.builtin"]          = { fg = colors.blue },

  ["@tag"]                   = { fg = colors.blue },
  ["@tag.attribute"]         = { fg = colors.gold, italic = true }, -- entity.other.attribute-name
  ["@tag.delimiter"]         = { fg = colors.fg2 },

  ["@punctuation.delimiter"] = { fg = colors.fg1 },
  ["@punctuation.bracket"]   = { fg = colors.fg0 },
  ["@punctuation.special"]   = { fg = colors.cyan },

  ["@operator"]              = { fg = colors.purple },
  ["@property"]              = { fg = colors.blue },       -- meta.property-name.css

  -- === LSP Diagnostics ===
  DiagnosticError = { fg = colors.pink },
  DiagnosticWarn  = { fg = colors.green },
  DiagnosticInfo  = { fg = colors.blue },
  DiagnosticHint  = { fg = colors.fg1 },

  -- Git signs
  DiffAdd     = { fg = colors.blue },
  DiffChange  = { fg = colors.cyan },
  DiffDelete  = { fg = colors.pink },
  DiffText    = { fg = colors.green },
}

-- Aplicar todos los highlight groups
for group, opts in pairs(groups) do
  vim.api.nvim_set_hl(0, group, opts)
end
