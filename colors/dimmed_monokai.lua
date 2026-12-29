vim.cmd('highlight clear')
if vim.fn.exists('syntax_on') == 1 then vim.cmd('syntax reset') end
vim.g.colors_name = 'dimmed-monokai'
vim.o.termguicolors = true

local palettes = {}

palettes.dark = {
  bg = '#1e1e1e', fg = '#c5c8c6', line = '#303030', float = '#272727',
  tabfill = '#282828', tab = '#404040', tab_sel = '#1e1e1e', tab_fg = '#d8d8d8',
  status = '#505050', status_fg = '#ffffff', status_nc_fg = '#b0b0b0',
  sep = '#505050', sbar = '#404040', thumb = '#505050',
  popup = '#525252', popup_sel = '#707070', popup_sel_fg = '#ffffff',
  select = '#434548', find = '#3a3d40', find_fg = '#c5c8c6',
  word = '#333360', word_s = '#437676', cur_fg = '#ffffff',
  linenr = '#6e6e6e', linenr_a = '#949494', ws = '#505037', cursor = '#c07020',

  comment = '#9A9B99', string = '#9AA83A', string_src = '#D08442',
  number = '#6089B4', const_lang = '#408080', const_user = '#8080FF',
  storage = '#9872A2', class = '#9B0000', func = '#CE6700', param = '#6089B4',
  libfunc = '#9872A2', keyword = '#676867', control = '#9872A2',
  variable = '#6089B4', property = '#9872A2',
  tag = '#D0B344', tag_name = '#6089B4', this = '#C7444A', invalid = '#FF0B00',
  raw = '#FF0080', link = '#AE81FF', heading = '#D0B344', emph = '#6089B4',
  call = '#c5c8c6', punct = '#c5c8c6', tag_delim = '#6089B4', italic_comment = false,

  error = '#f44747', warn = '#cd9731', info = '#6796e6', hint = '#b267e6',
  add = '#219186', change = '#cb4b16', delete = '#dc322f',
  diff_add = '#1f3a36', diff_change = '#3a2a1f', diff_delete = '#3a1f1f', diff_text = '#5a3d27',

  rb1 = '#FFD700', rb2 = '#DA70D6', rb3 = '#179FFF',

  term = {
    '#1e1e1e', '#C4265E', '#86B42B', '#B3B42B', '#6A7EC8', '#8C6BC8', '#56ADBC', '#e3e3dd',
    '#666666', '#f92672', '#A6E22E', '#e2e22e', '#819aff', '#AE81FF', '#66D9EF', '#f8f8f2',
  },
}

palettes.light = {
  bg = '#fdf6e3', fg = '#545454', line = '#f3ecd8', float = '#eee8d5',
  tabfill = '#eee8d5', tab = '#e2e4d1', tab_sel = '#bdd6c6', tab_fg = '#545454',
  status = '#e4dec3', status_fg = '#002b36', status_nc_fg = '#797878',
  sep = '#c9c4b2', sbar = '#dfd9c6', thumb = '#93a1a1',
  popup = '#fef8f5', popup_sel = '#2aa198', popup_sel_fg = '#ffffff',
  select = '#d2ceda', find = '#f0e0a0', find_fg = '#545454',
  word = '#dcdaf0', word_s = '#e8b04a', cur_fg = '#000000',
  linenr = '#93a1a1', linenr_a = '#657b83', ws = '#dcd5bf', cursor = '#c07020',

  comment = '#9A9B99', string = '#9AA83A', string_src = '#2aa198',
  number = '#6089B4', const_lang = '#6089B4', const_user = '#6089B4',
  storage = '#9872A2', class = '#9B0000', func = '#CE6700', param = '#6089B4',
  libfunc = '#CE6700', keyword = '#9872A2', control = '#9872A2',
  variable = '#6089B4', property = '#9872A2',
  tag = '#bc6800', tag_name = '#f07178', this = '#C7444A', invalid = '#FF5370',
  raw = '#aa78cb', link = '#304db9', heading = '#9AA83A', emph = '#f07178',
  call = '#CE6700', punct = '#9872A2', tag_delim = '#9872A2', italic_comment = true,

  error = '#e51400', warn = '#bf8803', info = '#1a85ff', hint = '#6c6c6c',
  add = '#219186', change = '#cb4b16', delete = '#dc322f',
  diff_add = '#d5e8d4', diff_change = '#f0e2c4', diff_delete = '#f3d3cd', diff_text = '#e6cd9a',

  rb1 = '#0431FA', rb2 = '#319331', rb3 = '#7B3814',

  term = {
    '#000000', '#cd3131', '#00BC00', '#949800', '#0451a5', '#bc05bc', '#0598bc', '#555555',
    '#666666', '#cd3131', '#14CE14', '#b5ba00', '#0451a5', '#bc05bc', '#0598bc', '#a5a5a5',
  },
}

local c = palettes[vim.o.background == 'light' and 'light' or 'dark']

local function hl(group, opts) vim.api.nvim_set_hl(0, group, opts) end

for i, col in ipairs(c.term) do vim.g['terminal_color_' .. (i - 1)] = col end

-- Editor UI
hl('Normal',       { fg = c.fg, bg = c.bg })
hl('NormalNC',     { fg = c.fg, bg = c.bg })
hl('NormalFloat',  { fg = c.fg, bg = c.float })
hl('FloatBorder',  { fg = c.sep, bg = c.float })
hl('FloatTitle',   { fg = c.tag, bg = c.float, bold = true })
hl('Cursor',       { fg = c.bg, bg = c.cursor })
hl('lCursor',      { link = 'Cursor' })
hl('TermCursor',   { link = 'Cursor' })
hl('CursorLine',   { bg = c.line })
hl('CursorColumn', { bg = c.line })
hl('ColorColumn',  { bg = c.line })
hl('LineNr',       { fg = c.linenr })
hl('CursorLineNr', { fg = c.linenr_a, bg = c.line })
hl('SignColumn',   { fg = c.linenr, bg = c.bg })
hl('FoldColumn',   { fg = c.linenr, bg = c.bg })
hl('Folded',       { fg = c.comment, bg = c.line })
hl('Visual',       { bg = c.select })
hl('VisualNOS',    { bg = c.select })
hl('Search',       { fg = c.find_fg, bg = c.find })
hl('CurSearch',    { fg = c.cur_fg, bg = c.word_s })
hl('IncSearch',    { fg = c.cur_fg, bg = c.word_s })
hl('Substitute',   { fg = c.cur_fg, bg = c.word_s })
hl('MatchParen',   { bg = c.word, bold = true })
hl('NonText',      { fg = c.ws })
hl('Whitespace',   { fg = c.ws })
hl('SpecialKey',   { fg = c.ws })
hl('EndOfBuffer',  { fg = c.bg })
hl('Conceal',      { fg = c.comment })
hl('Directory',    { fg = c.variable })
hl('Title',        { fg = c.tag, bold = true })
hl('WinSeparator', { fg = c.sep })
hl('VertSplit',    { link = 'WinSeparator' })
hl('QuickFixLine', { bg = c.select })

hl('StatusLine',   { fg = c.status_fg, bg = c.status })
hl('StatusLineNC', { fg = c.status_nc_fg, bg = c.tabfill })
hl('TabLine',      { fg = c.tab_fg, bg = c.tab })
hl('TabLineSel',   { fg = c.status_fg, bg = c.tab_sel, bold = true })
hl('TabLineFill',  { bg = c.tabfill })
hl('WinBar',       { fg = c.fg, bg = c.bg })
hl('WinBarNC',     { fg = c.comment, bg = c.bg })

hl('Pmenu',        { fg = c.fg, bg = c.popup })
hl('PmenuSel',     { fg = c.popup_sel_fg, bg = c.popup_sel })
hl('PmenuSbar',    { bg = c.sbar })
hl('PmenuThumb',   { bg = c.thumb })
hl('WildMenu',     { link = 'PmenuSel' })

hl('ErrorMsg',     { fg = c.error })
hl('WarningMsg',   { fg = c.warn })
hl('MoreMsg',      { fg = c.string })
hl('ModeMsg',      { fg = c.fg, bold = true })
hl('Question',     { fg = c.string })

-- Diff
hl('DiffAdd',      { bg = c.diff_add })
hl('DiffChange',   { bg = c.diff_change })
hl('DiffDelete',   { fg = c.delete, bg = c.diff_delete })
hl('DiffText',     { bg = c.diff_text })
hl('Added',        { fg = c.add })
hl('Changed',      { fg = c.change })
hl('Removed',      { fg = c.delete })

-- Spell
hl('SpellBad',     { undercurl = true, sp = c.error })
hl('SpellCap',     { undercurl = true, sp = c.warn })
hl('SpellLocal',   { undercurl = true, sp = c.info })
hl('SpellRare',    { undercurl = true, sp = c.hint })

-- Diagnostics / LSP
hl('DiagnosticError', { fg = c.error })
hl('DiagnosticWarn',  { fg = c.warn })
hl('DiagnosticInfo',  { fg = c.info })
hl('DiagnosticHint',  { fg = c.hint })
hl('DiagnosticOk',    { fg = c.add })
hl('DiagnosticUnderlineError', { undercurl = true, sp = c.error })
hl('DiagnosticUnderlineWarn',  { undercurl = true, sp = c.warn })
hl('DiagnosticUnderlineInfo',  { undercurl = true, sp = c.info })
hl('DiagnosticUnderlineHint',  { undercurl = true, sp = c.hint })
hl('LspReferenceText',  { bg = c.word })
hl('LspReferenceRead',  { bg = c.word })
hl('LspReferenceWrite', { bg = c.word_s })
hl('LspInlayHint',      { fg = c.comment, bg = c.line })

-- Vim syntax groups
hl('Comment',      { fg = c.comment, italic = c.italic_comment })
hl('Constant',     { fg = c.const_user })
hl('String',       { fg = c.string })
hl('Character',    { fg = c.const_user })
hl('Number',       { fg = c.number })
hl('Float',        { fg = c.number })
hl('Boolean',      { fg = c.const_lang })
hl('Identifier',   { fg = c.variable })
hl('Function',     { fg = c.func })
hl('Statement',    { fg = c.keyword })
hl('Conditional',  { fg = c.control })
hl('Repeat',       { fg = c.control })
hl('Label',        { fg = c.control })
hl('Operator',     { fg = c.keyword })
hl('Keyword',      { fg = c.keyword })
hl('Exception',    { fg = c.control })
hl('PreProc',      { fg = c.control })
hl('Include',      { fg = c.control })
hl('Define',       { fg = c.control })
hl('Macro',        { fg = c.control })
hl('PreCondit',    { fg = c.control })
hl('Type',         { fg = c.class })
hl('StorageClass', { fg = c.storage })
hl('Structure',    { fg = c.storage })
hl('Typedef',      { fg = c.storage })
hl('Special',      { fg = c.string_src })
hl('SpecialChar',  { fg = c.string_src })
hl('Tag',          { fg = c.tag })
hl('Delimiter',    { fg = c.punct })
hl('SpecialComment', { fg = c.comment })
hl('Debug',        { fg = c.string_src })
hl('Underlined',   { fg = c.link, underline = true })
hl('Error',        { fg = c.invalid })
hl('Todo',         { fg = c.tag, bold = true })

-- Treesitter
local ts = {
  ['@variable']              = { fg = c.variable },
  ['@variable.builtin']      = { fg = c.this },
  ['@variable.parameter']    = { fg = c.param },
  ['@variable.member']       = { fg = c.property },
  ['@property']              = { fg = c.property },
  ['@field']                 = { fg = c.property },
  ['@constant']              = { fg = c.const_user },
  ['@constant.builtin']      = { fg = c.const_lang },
  ['@constant.macro']        = { fg = c.const_user },
  ['@module']                = { fg = c.class },
  ['@namespace']             = { fg = c.class },
  ['@string']                = { fg = c.string },
  ['@string.escape']         = { fg = c.string_src },
  ['@string.regexp']         = { fg = c.string_src },
  ['@character']             = { fg = c.const_user },
  ['@number']                = { fg = c.number },
  ['@number.float']          = { fg = c.number },
  ['@boolean']               = { fg = c.const_lang },
  ['@type']                  = { fg = c.class },
  ['@type.builtin']          = { fg = c.storage },
  ['@type.qualifier']        = { fg = c.storage },
  ['@attribute']             = { fg = c.tag },
  ['@function']              = { fg = c.func },
  ['@function.call']         = { fg = c.call },
  ['@function.builtin']      = { fg = c.libfunc },
  ['@function.method']       = { fg = c.func },
  ['@function.method.call']  = { fg = c.call },
  ['@constructor']           = { fg = c.class },
  ['@keyword']               = { fg = c.keyword },
  ['@keyword.function']      = { fg = c.storage },
  ['@keyword.type']          = { fg = c.storage },
  ['@keyword.modifier']      = { fg = c.storage },
  ['@keyword.import']        = { fg = c.control },
  ['@keyword.conditional']   = { fg = c.control },
  ['@keyword.repeat']        = { fg = c.control },
  ['@keyword.return']        = { fg = c.control },
  ['@keyword.exception']     = { fg = c.control },
  ['@keyword.operator']      = { fg = c.control },
  ['@operator']              = { fg = c.keyword },
  ['@punctuation']           = { fg = c.punct },
  ['@punctuation.bracket']   = { fg = c.punct },
  ['@punctuation.delimiter'] = { fg = c.punct },
  ['@punctuation.special']   = { fg = c.string_src },
  ['@comment']               = { fg = c.comment, italic = c.italic_comment },
  ['@comment.todo']          = { fg = c.tag, bold = true },
  ['@comment.error']         = { fg = c.error, bold = true },
  ['@comment.warning']       = { fg = c.warn, bold = true },
  ['@tag']                   = { fg = c.tag_name },
  ['@tag.attribute']         = { fg = c.tag },
  ['@tag.delimiter']         = { fg = c.tag_delim },
  ['@markup.heading']        = { fg = c.heading, bold = true },
  ['@markup.strong']         = { fg = c.emph, bold = true },
  ['@markup.italic']         = { fg = c.emph, italic = true },
  ['@markup.strikethrough']  = { strikethrough = true },
  ['@markup.raw']            = { fg = c.raw },
  ['@markup.link']           = { fg = c.link },
  ['@markup.link.url']       = { fg = c.link, underline = true },
  ['@markup.quote']          = { fg = c.storage, italic = true },
  ['@markup.list']           = { fg = c.string },
  ['@diff.plus']             = { fg = c.add },
  ['@diff.minus']            = { fg = c.delete },
  ['@diff.delta']            = { fg = c.change },
}
for group, opts in pairs(ts) do hl(group, opts) end

-- LSP semantic tokens
hl('@lsp.type.class',     { link = '@type' })
hl('@lsp.type.interface', { link = '@type' })
hl('@lsp.type.parameter', { link = '@variable.parameter' })
hl('@lsp.type.property',  { link = '@property' })
hl('@lsp.type.namespace', { link = '@module' })

hl('RainbowDelimiterYellow', { fg = c.rb1 })
hl('RainbowDelimiterViolet', { fg = c.rb2 })
hl('RainbowDelimiterBlue',   { fg = c.rb3 })
