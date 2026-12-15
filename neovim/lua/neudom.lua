local Palette = require("palette")

local M = {}

local function create_group(palette)
  local basic = {
    NeuBgH = {bg = palette.bgh.g, bold = false, italic = false, ctermbg = palette.bgh.c, cterm = {}},
    NeuBgM = {bg = palette.bgm.g, bold = false, italic = false, ctermbg = palette.bgm.c, cterm = {}},
    NeuBgS = {bg = palette.bgs.g, bold = false, italic = false, ctermbg = palette.bgs.c, cterm = {}},

    NeuFgH = {fg = palette.fgh.g, bold = false, italic = false, ctermfg = palette.fgh.c, cterm = {}},
    NeuFgM = {fg = palette.fgm.g, bold = false, italic = false, ctermfg = palette.fgm.c, cterm = {}},
    NeuFgS = {fg = palette.fgs.g, bold = false, italic = false, ctermfg = palette.fgs.c, cterm = {}},

    NeuGrayH = {fg = palette.grayh.g, bold = false, italic = false, ctermfg = palette.grayh.c, cterm = {}},
    NeuGrayM = {fg = palette.graym.g, bold = false, italic = false, ctermfg = palette.graym.c, cterm = {}},
    NeuGrayS = {fg = palette.grays.g, bold = false, italic = false, ctermfg = palette.grays.c, cterm = {}},

    NeuError = {fg = palette.red.g, bold = false, italic = false, ctermfg = palette.red.c, cterm = {}},
    NeuWarning = {fg = palette.orange.g, bold = false, italic = false, ctermfg = palette.orange.c, cterm = {}},
    NeuInfo = {fg = palette.blue.g, bold = false, italic = false, ctermfg = palette.blue.c, cterm = {}},
    NeuHint = {fg = palette.green.g, bold = false, italic = false, ctermfg = palette.green.c, cterm = {}},
  }

  local rainbow = {
    {NeuRed = {fg = palette.red.g, bold = false, italic = false, ctermfg = palette.red.c, cterm = {}}},
    {NeuOrange = {fg = palette.orange.g, bold = false, italic = false, ctermfg = palette.orange.c, cterm = {}}},
    {NeuYellow = {fg = palette.yellow.g, bold = false, italic = false, ctermfg = palette.yellow.c, cterm = {}}},
    {NeuGreen = {fg = palette.green.g, bold = false, italic = false, ctermfg = palette.green.c, cterm = {}}},
    {NeuCyan = {fg = palette.cyan.g, bold = false, italic = false, ctermfg = palette.cyan.c, cterm = {}}},
    {NeuBlue = {fg = palette.blue.g, bold = false, italic = false, ctermfg = palette.blue.c, cterm = {}}},
    {NeuPurple = {fg = palette.purple.g, bold = false, italic = false, ctermfg = palette.purple.c, cterm = {}}},
    {NeuSpecial = {fg = palette.special.g, bold = false, italic = false, ctermfg = palette.special.c, cterm = {}}},
  }

  return {basic = basic, rainbow = rainbow}
end

local function define_variant(group, option, reverse_fg)
  vim.api.nvim_set_hl(0, group, option)

  vim.api.nvim_set_hl(
    0, group .. "Bold",
    vim.tbl_extend("force", option, {bold = true, cterm = {bold = true}}))

  vim.api.nvim_set_hl(
    0, group .. "Italic",
    vim.tbl_extend("force", option, {italic = true, cterm = {italic = true}}))

  if reverse_fg then
    vim.api.nvim_set_hl(0, group .. "ReverseBold", {
      fg = reverse_fg.g, bg = option.fg, bold = true,
      ctermfg = reverse_fg.c, ctermbg = option.ctermfg, cterm = {bold = true},
    })
  end
end

local function pick_accent(rainbow)
  local function pick()
    return next(rainbow[math.random(#rainbow)])
  end

  local function pick_option()
    local _, option = pick()
    return option
  end

  return {
    CursorLineNr = pick(),
    MoreMsg = pick(),
    FloatBorder = pick(),
    PmenuSel = pick_option(),
    PmenuThumb = pick_option(),
    Question = pick_option(),
    TabLineSel = pick(),
    Title = pick(),
  }
end

local function rainbow_shuffle()
  local rainbow = {
    "NeuRed",
    "NeuOrange",
    "NeuYellow",
    "NeuGreen",
    "NeuCyan",
    "NeuBlue",
    "NeuPurple"
  }

  for i = #rainbow, 2, -1 do
    local j = math.random(i)
    rainbow[i], rainbow[j] = rainbow[j], rainbow[i]
  end

  return rainbow
end

local function hl_native(palette, accent)
  vim.api.nvim_set_hl(0, "Comment", {fg = palette.graym.g, italic = true, ctermfg = palette.graym.c, cterm = {italic = true}})
  vim.api.nvim_set_hl(0, "Normal", {fg = palette.fgm.g, bg = palette.bgm.g, ctermfg = palette.fgm.c, ctermbg = palette.bgm.c})
  vim.api.nvim_set_hl(0, "NormalNC", {fg = palette.fgm.g, bg = palette.bgs.g, ctermfg = palette.fgm.c, ctermbg = palette.bgs.c})

  -- Order mostly following `:h highlight-groups`.
  vim.api.nvim_set_hl(0, "ColorColumn", {bg = palette.bgs.g, ctermbg = palette.bgs.c})
  vim.api.nvim_set_hl(0, "CurSearch", {fg = palette.bgh.g, bg = palette.special.g, bold = true, ctermfg = palette.bgh.c, ctermbg = palette.special.c, cterm = {bold = true}})
  vim.api.nvim_set_hl(0, "Cursor", {reverse = true, cterm = {reverse = true}})
  vim.api.nvim_set_hl(0, "lCursor", {link = "Cursor"})
  vim.api.nvim_set_hl(0, "CursorColumn", {link = "ColorColumn"})
  vim.api.nvim_set_hl(0, "CursorLine", {link = "ColorColumn"})
  vim.api.nvim_set_hl(0, "Directory", {link = "NeuBlueBold"})
  vim.api.nvim_set_hl(0, "DiffAdd", {fg = palette.bgm.g, bg = palette.green.g, ctermfg = palette.bgm.c, ctermbg = palette.green.c})
  vim.api.nvim_set_hl(0, "DiffChange", {fg = palette.bgm.g, bg = palette.orange.g, ctermfg = palette.bgm.c, ctermbg = palette.orange.c})
  vim.api.nvim_set_hl(0, "DiffDelete", {fg = palette.bgm.g, bg = palette.red.g, ctermfg = palette.bgm.c, ctermbg = palette.red.c})
  vim.api.nvim_set_hl(0, "DiffText", {fg = palette.bgm.g, bg = palette.yellow.g, ctermfg = palette.bgm.c, ctermbg = palette.yellow.c})
  vim.api.nvim_set_hl(0, "EndOfBuffer", {link = "NeuGrayM"})
  vim.api.nvim_set_hl(0, "TermCursor", {link = "NeuSpecialBold"})
  vim.api.nvim_set_hl(0, "OkMsg", {link = "NeuGreenReverseBold"})
  vim.api.nvim_set_hl(0, "WarningMsg", {link = "NeuYellowReverseBold"})
  vim.api.nvim_set_hl(0, "ErrorMsg", {link = "NeuRedReverseBold"})
  vim.api.nvim_set_hl(0, "Folded", {link = "Comment"})
  vim.api.nvim_set_hl(0, "SignColumn", {link = "Comment"})
  vim.api.nvim_set_hl(0, "LineNr", {link = "NeuGrayM"})
  vim.api.nvim_set_hl(0, "CursorLineNr", {link = accent.CursorLineNr})
  vim.api.nvim_set_hl(0, "MatchParen", {bg = palette.grays.g, underline = true, ctermbg = palette.grays.c, cterm = {underline = true}})
  vim.api.nvim_set_hl(0, "ModeMsg", {link = "Normal"})
  vim.api.nvim_set_hl(0, "MsgArea", {link = "Normal"})
  vim.api.nvim_set_hl(0, "MoreMsg", {link = accent.MoreMsg})
  vim.api.nvim_set_hl(0, "NonText", {link = "Comment"})
  vim.api.nvim_set_hl(0, "NormalFloat", {link = "Normal"})
  vim.api.nvim_set_hl(0, "FloatBorder", {link = accent.FloatBorder})
  vim.api.nvim_set_hl(0, "FloatTitle", {link = "FloatBorder"})
  vim.api.nvim_set_hl(0, "Pmenu", {})
  vim.api.nvim_set_hl(0, "PmenuSel", {fg = palette.bgm.g, bg = accent.PmenuSel.fg, bold = true, ctermfg = palette.bgm.c, ctermbg = accent.PmenuSel.ctermfg, cterm = {bold = true}})
  vim.api.nvim_set_hl(0, "PmenuSbar", {bg = palette.bgm.g, ctermbg = palette.bgm.c})
  vim.api.nvim_set_hl(0, "PmenuThumb", {bg = accent.PmenuThumb.fg, ctermbg = accent.PmenuThumb.ctermfg})
  vim.api.nvim_set_hl(0, "Question", {fg = accent.Question.fg, bg = palette.bgm.g, ctermfg = accent.Question.ctermfg, ctermbg = palette.bgm.c})
  vim.api.nvim_set_hl(0, "QuickFixLine", {link = "CursorLine"})
  vim.api.nvim_set_hl(0, "Search", {fg = palette.special.g, bg = palette.graym.g, ctermfg = palette.special.c, ctermbg = palette.graym.c})
  vim.api.nvim_set_hl(0, "SpecialKey", {link = "Comment"})
  vim.api.nvim_set_hl(0, "SpellBad", {fg = palette.red.g, undercurl = true, ctermfg = palette.red.c, cterm = {undercurl = true}})
  vim.api.nvim_set_hl(0, "SpellCap", {fg = palette.orange.g, undercurl = true, ctermfg = palette.orange.c, cterm = {undercurl = true}})
  vim.api.nvim_set_hl(0, "SpellLocal", {fg = palette.blue.g, undercurl = true, ctermfg = palette.blue.c, cterm = {undercurl = true}})
  vim.api.nvim_set_hl(0, "SpellRare", {fg = palette.green.g, undercurl = true, ctermfg = palette.green.c, cterm = {undercurl = true}})
  vim.api.nvim_set_hl(0, "StatusLine", {link = "Normal"})
  vim.api.nvim_set_hl(0, "StatusLineNC", {link = "StatusLine"})
  vim.api.nvim_set_hl(0, "TabLineSel", {link = accent.TabLineSel})
  vim.api.nvim_set_hl(0, "Title", {link = accent.Title})
  vim.api.nvim_set_hl(0, "Visual", {bg = palette.grays.g, ctermbg = palette.grays.c})
  vim.api.nvim_set_hl(0, "WhiteSpace", {link = "Visual"})
  vim.api.nvim_set_hl(0, "WinBar", {link = "StatusLine"})
  vim.api.nvim_set_hl(0, "WinBarNC", {link = "StatusLineNC"})
  vim.api.nvim_set_hl(0, "WinSeparator", {fg = palette.bgm.g, bg = palette.bgm.g, ctermfg = palette.bgm.c, ctermbg = palette.bgm.c})
  vim.api.nvim_set_hl(0, "Menu", {link = "Pmenu"})
  vim.api.nvim_set_hl(0, "Scrollbar", {link = "PmenuSbar"})
  vim.api.nvim_set_hl(0, "Tooltip", {link = "Title"})
end

local function hl_syntax(rainbow)
  vim.api.nvim_set_hl(0, "Boolean", {link = rainbow[1]})

  vim.api.nvim_set_hl(0, "Character", {link = rainbow[2]})
  vim.api.nvim_set_hl(0, "String", {link = "Character"})

  vim.api.nvim_set_hl(0, "Constant", {link = rainbow[3]})

  vim.api.nvim_set_hl(0, "Keyword", {link = rainbow[4]})
  vim.api.nvim_set_hl(0, "Operator", {link = "Keyword"})
  vim.api.nvim_set_hl(0, "Statement", {link = rainbow[4] .. "Italic"})

  vim.api.nvim_set_hl(0, "PreProc", {link = rainbow[5]})
  vim.api.nvim_set_hl(0, "Include", {link = rainbow[5] .. "Bold"})

  vim.api.nvim_set_hl(0, "Identifier", {link = rainbow[6]})
  vim.api.nvim_set_hl(0, "Function", {link = rainbow[6] .. "Bold"})

  vim.api.nvim_set_hl(0, "Type", {link = rainbow[7]})
  vim.api.nvim_set_hl(0, "StorageClass", {link = rainbow[7] .. "Bold"})
  vim.api.nvim_set_hl(0, "Structure", {link = "StorageClass"})

  vim.api.nvim_set_hl(0, "Special", {link = "NeuSpecial"})
  vim.api.nvim_set_hl(0, "SpecialChar", {link = "NeuSpecialBold"})
  vim.api.nvim_set_hl(0, "Delimiter", {link = "SpecialChar"})
  vim.api.nvim_set_hl(0, "SpecialComment", {link = "NeuSpecialItalic"})

  local tag = vim.api.nvim_get_hl(0, {name = "Special", link = false})
  tag.underline = true
  tag.cterm = {underline = true}
  vim.api.nvim_set_hl(0, "Tag", tag)

  vim.api.nvim_set_hl(0, "Debug", {link = "NeuHint"})
  vim.api.nvim_set_hl(0, "Todo", {link = "NeuWarning"})
  vim.api.nvim_set_hl(0, "Error", {link = "NeuError"})
end

local function hl_treesitter()
  vim.api.nvim_set_hl(0, "@variable", {link = "Identifier"})
  vim.api.nvim_set_hl(0, "@keyword.conditional", {link = "Conditional"})
  vim.api.nvim_set_hl(0, "@keyword.repeat", {link = "Repeat"})
  vim.api.nvim_set_hl(0, "@keyword.exception", {link = "Exception"})
  vim.api.nvim_set_hl(0, "@keyword.import", {link = "Include"})
  vim.api.nvim_set_hl(0, "@keyword.directive", {link = "PreProc"})
end

local function hl_terminal(palette)
  vim.g.terminal_color_0 = palette.bgs.g
  vim.g.terminal_color_8 = palette.bgm.g

  vim.g.terminal_color_1 = palette.red.g
  vim.g.terminal_color_9 = palette.red.g

  vim.g.terminal_color_2 = palette.green.g
  vim.g.terminal_color_10 = palette.green.g

  vim.g.terminal_color_3 = palette.yellow.g
  vim.g.terminal_color_11 = palette.yellow.g

  vim.g.terminal_color_4 = palette.blue.g
  vim.g.terminal_color_12 = palette.blue.g

  vim.g.terminal_color_5 = palette.purple.g
  vim.g.terminal_color_13 = palette.purple.g

  vim.g.terminal_color_6 = palette.cyan.g
  vim.g.terminal_color_14 = palette.cyan.g

  vim.g.terminal_color_7 = palette.fgs.g
  vim.g.terminal_color_15 = palette.fgm.g
end

-- Keep the same colors when :colorscheme neudom is reloaded in this instance.
local palette_name, accent, syntax_rainbow

function M.setup()
  vim.cmd("highlight clear")

  if vim.fn.exists("syntax_on") == 1 then
    vim.cmd("syntax reset")
  end

  vim.o.bg = "dark"
  vim.g["colors_name"] = "neudom"

  local palette = Palette.get(palette_name)
  local hlgrp = create_group(palette)
  palette_name = Palette.current()
  accent = accent or pick_accent(hlgrp.rainbow)
  syntax_rainbow = syntax_rainbow or rainbow_shuffle()

  for group, option in pairs(hlgrp.basic) do
    define_variant(group, option)
  end

  for _, color in ipairs(hlgrp.rainbow) do
    local group, option = next(color)
    define_variant(group, option, palette.bgm)
  end

  hl_native(palette, accent)
  hl_syntax(syntax_rainbow)
  hl_treesitter()
  hl_terminal(palette)
end

return M
