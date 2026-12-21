vim.cmd("hi clear")
if vim.fn.exists("syntax_on") == 1 then vim.cmd("syntax reset") end
vim.g.colors_name = "wal"
vim.o.termguicolors = true

local ok, c = pcall(dofile, vim.fn.expand("~/.cache/wal/nvim-wal.lua"))
if not ok then return end

local hl = function(name, opts) vim.api.nvim_set_hl(0, name, opts) end
local groups = {
  Normal = { fg = c.fg, bg = c.bg },
  NormalFloat = { fg = c.fg, bg = c.c0 },
  FloatBorder = { fg = c.c4, bg = c.c0 },
  CursorLine = { bg = c.c0 },
  ColorColumn = { bg = c.c0 },
  Visual = { fg = c.bg, bg = c.c4 },
  LineNr = { fg = c.c8 },
  CursorLineNr = { fg = c.c4, bold = true },
  SignColumn = { bg = c.bg },
  WinSeparator = { fg = c.c8 },
  Folded = { fg = c.c8, bg = c.c0 },
  NonText = { fg = c.c8 },
  EndOfBuffer = { fg = c.bg },
  Comment = { fg = c.c8, italic = true },
  Constant = { fg = c.c3 },
  String = { fg = c.c2 },
  Character = { fg = c.c2 },
  Number = { fg = c.c3 },
  Boolean = { fg = c.c3 },
  Identifier = { fg = c.c1 },
  Function = { fg = c.c4 },
  Statement = { fg = c.c5 },
  Keyword = { fg = c.c5 },
  Operator = { fg = c.c6 },
  PreProc = { fg = c.c6 },
  Type = { fg = c.c3 },
  Special = { fg = c.c6 },
  Delimiter = { fg = c.fg },
  Underlined = { fg = c.c4, underline = true },
  Error = { fg = c.c1, bg = c.bg },
  Todo = { fg = c.bg, bg = c.c3, bold = true },
  Search = { fg = c.bg, bg = c.c3 },
  IncSearch = { fg = c.bg, bg = c.c1 },
  MatchParen = { fg = c.c1, bold = true, underline = true },
  Pmenu = { fg = c.fg, bg = c.c0 },
  PmenuSel = { fg = c.bg, bg = c.c4 },
  StatusLine = { fg = c.bg, bg = c.c4 },
  StatusLineNC = { fg = c.fg, bg = c.c0 },
  TabLine = { fg = c.fg, bg = c.c0 },
  TabLineSel = { fg = c.bg, bg = c.c4 },
  TabLineFill = { bg = c.bg },
  DiffAdd = { bg = c.c2, fg = c.bg },
  DiffChange = { bg = c.c3, fg = c.bg },
  DiffDelete = { bg = c.c1, fg = c.bg },
  DiffText = { bg = c.c4, fg = c.bg },
  DiagnosticError = { fg = c.c1 },
  DiagnosticWarn = { fg = c.c3 },
  DiagnosticInfo = { fg = c.c4 },
  DiagnosticHint = { fg = c.c6 },
}
for name, opts in pairs(groups) do hl(name, opts) end
