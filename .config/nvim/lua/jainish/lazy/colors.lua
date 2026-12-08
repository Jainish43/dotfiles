-- 0x96f "Darker" — mirrors Zed's "0x96f Theme Darker" (0x96f-org/0x96f-zed-theme)
-- The 0x96f.nvim plugin ships only the base variant (#262427 bg) and maps a few
-- tokens differently from Zed, so we apply the Darker UI + Zed syntax on top.

local p = {
    -- UI (Darker variant)
    bg          = "#1E1C1F", -- editor.background
    bg_dark     = "#141314", -- status/tab/panel background
    bg_float    = "#2A262A", -- elevated_surface.background
    bg_active   = "#1D1C1D", -- tab.active_background
    cursorline  = "#2B282A", -- editor.active_line.background
    selection   = "#423C42", -- #AD9DAD40 blended over bg
    border      = "#0D080D",
    split       = "#080808", -- pane_group.border
    indent      = "#383838",
    line_nr     = "#A6A6A5",
    fg          = "#FCFCFC",
    fg_muted    = "#BCBCBC",
    fg_dim      = "#8B8B8B",
    cursor      = "#FFBD3E",

    -- Syntax (Zed token colors)
    comment     = "#757075",
    keyword     = "#FF8787",
    func        = "#C6E472",
    property    = "#C6E472",
    string      = "#FFD271",
    number      = "#AEA3E6",
    boolean     = "#AEE8F4",
    type        = "#AEE8F4",
    operator    = "#AEE8F4",
    constant    = "#FC9D6F",
    attribute   = "#FC9D6F",
    tag         = "#64D2E8",
    variant     = "#49CAE4",

    red         = "#FF7272",
    green       = "#BCDF59",
    blue        = "#49CAE4",
    orange      = "#FC9D6F",
}

local function apply_darker()
    local hl = function(group, opts) vim.api.nvim_set_hl(0, group, opts) end

    -- Editor UI
    hl("Normal",       { fg = p.fg, bg = p.bg })
    hl("NormalNC",     { fg = p.fg, bg = p.bg })
    hl("NormalFloat",  { fg = p.fg, bg = p.bg_float })
    hl("FloatBorder",  { fg = p.comment, bg = p.bg_float })
    hl("SignColumn",   { bg = p.bg })
    hl("FoldColumn",   { fg = p.fg_dim, bg = p.bg })
    hl("EndOfBuffer",  { fg = p.bg })
    hl("LineNr",       { fg = p.line_nr, bg = p.bg })
    hl("CursorLineNr", { fg = p.fg, bg = p.cursorline })
    hl("CursorLine",   { bg = p.cursorline })
    hl("CursorColumn", { bg = p.cursorline })
    hl("ColorColumn",  { bg = p.cursorline })
    hl("Visual",       { bg = p.selection })
    hl("WinSeparator", { fg = p.split, bg = p.bg })
    hl("VertSplit",    { fg = p.split, bg = p.bg })
    hl("StatusLine",   { fg = p.fg, bg = p.bg_dark })
    hl("StatusLineNC", { fg = p.fg_dim, bg = p.bg_dark })
    hl("TabLine",      { fg = p.fg_dim, bg = p.bg_dark })
    hl("TabLineFill",  { bg = p.bg_dark })
    hl("TabLineSel",   { fg = p.fg, bg = p.bg_active })
    hl("Pmenu",        { fg = p.fg, bg = p.bg_float })
    hl("PmenuSel",     { fg = p.fg, bg = "#3D383D" })
    hl("MatchParen",   { bg = "#5D5D5D" })
    hl("Cursor",       { fg = p.bg, bg = p.cursor })

    -- Telescope (keep it on the darker surface)
    hl("TelescopeNormal",        { fg = p.fg, bg = p.bg })
    hl("TelescopeResultsNormal", { fg = p.fg, bg = p.bg })
    hl("TelescopePreviewNormal", { fg = p.fg, bg = p.bg })
    hl("TelescopeBorder",        { fg = p.comment, bg = p.bg })
    hl("TelescopeResultsBorder", { fg = p.comment, bg = p.bg })
    hl("TelescopePreviewBorder", { fg = p.comment, bg = p.bg })
    hl("TelescopePromptNormal",  { fg = p.fg, bg = p.bg_float })
    hl("TelescopePromptBorder",  { fg = p.comment, bg = p.bg_float })

    -- Legacy (regex) syntax groups
    hl("Comment",    { fg = p.comment })
    hl("Constant",   { fg = p.constant })
    hl("String",     { fg = p.string })
    hl("Character",  { fg = p.string })
    hl("Number",     { fg = p.number })
    hl("Float",      { fg = p.number })
    hl("Boolean",    { fg = p.boolean })
    hl("Identifier", { fg = p.fg })
    hl("Function",   { fg = p.func })
    hl("Statement",  { fg = p.keyword })
    hl("Keyword",    { fg = p.keyword })
    hl("Operator",   { fg = p.operator })
    hl("Type",       { fg = p.type })
    hl("Special",    { fg = p.constant })
    hl("Delimiter",  { fg = p.fg })
    hl("Tag",        { fg = p.tag })

    -- Treesitter — mapped to Zed's syntax table
    hl("@comment",               { fg = p.comment })
    hl("@comment.documentation", { fg = p.comment })

    hl("@keyword",          { fg = p.keyword })
    hl("@keyword.function", { fg = p.keyword })
    hl("@keyword.return",   { fg = p.keyword })
    hl("@keyword.import",   { fg = p.keyword })
    hl("@keyword.operator", { fg = p.keyword })
    hl("@keyword.coroutine",{ fg = p.keyword })
    hl("@conditional",      { fg = p.keyword })
    hl("@repeat",           { fg = p.keyword })

    hl("@function",             { fg = p.func })
    hl("@function.call",        { fg = p.func })
    hl("@function.builtin",     { fg = p.func })
    hl("@function.method",      { fg = p.func })
    hl("@function.method.call", { fg = p.func })
    hl("@constructor",          { fg = p.type })

    hl("@property",        { fg = p.property }) -- YAML/JSON keys, struct fields
    hl("@field",           { fg = p.property })
    hl("@variable.member", { fg = p.property }) -- obj.attr (Python/Go)

    hl("@variable",           { fg = p.fg })
    hl("@variable.parameter", { fg = p.fg })
    hl("@variable.builtin",   { fg = p.type })  -- self, this
    hl("@module",             { fg = p.fg })

    hl("@string",                { fg = p.string })
    hl("@string.escape",         { fg = p.string })
    hl("@string.regexp",         { fg = p.string })
    hl("@string.special",        { fg = p.constant })
    hl("@string.special.symbol", { fg = p.constant })
    hl("@string.special.url",    { fg = p.tag, underline = true })
    hl("@character",             { fg = p.string })

    hl("@number",           { fg = p.number })
    hl("@number.float",     { fg = p.number })
    hl("@boolean",          { fg = p.boolean })
    hl("@constant",         { fg = p.constant })
    hl("@constant.builtin", { fg = p.constant }) -- None, nil, null

    hl("@type",            { fg = p.type })
    hl("@type.builtin",    { fg = p.type })
    hl("@type.definition", { fg = p.type })
    hl("@attribute",       { fg = p.attribute }) -- decorators
    hl("@label",           { fg = p.property, bold = true })
    hl("@operator",        { fg = p.operator })

    hl("@punctuation",           { fg = p.fg })
    hl("@punctuation.bracket",   { fg = p.fg })
    hl("@punctuation.delimiter", { fg = p.fg })
    hl("@punctuation.special",   { fg = p.string })

    hl("@tag",           { fg = p.tag })
    hl("@tag.attribute", { fg = p.attribute })
    hl("@tag.delimiter", { fg = p.fg })

    for i = 1, 6 do hl("@markup.heading." .. i, { fg = p.string, bold = true }) end
    hl("@markup.heading",    { fg = p.string, bold = true })
    hl("@markup.list",       { fg = p.string })
    hl("@markup.raw",        { fg = p.func })
    hl("@markup.link",       { fg = p.tag })
    hl("@markup.link.url",   { fg = p.tag, underline = true })
    hl("@markup.link.label", { fg = p.tag })

    -- Zed colors purely from treesitter. LSP semantic tokens (gopls, pyright,
    -- lua_ls...) paint on top of it and cause "patchy" spots like `rand` turning
    -- white inside "math/rand". Blank every @lsp.* group so treesitter shows
    -- through; LSP features (hover, goto, diagnostics) are unaffected.
    for _, group in ipairs(vim.fn.getcompletion("@lsp", "highlight")) do
        hl(group, {})
    end
end

function ColorMyPencils(color)
    vim.opt.termguicolors = true
    vim.cmd.colorscheme(color or "0x96f")
end

return {
    "0x96f-org/0x96f.nvim",
    name = "0x96f",
    lazy = false,
    priority = 1000,
    config = function()
        -- Re-apply the Darker overrides whenever 0x96f is (re)loaded
        vim.api.nvim_create_autocmd("ColorScheme", {
            group = vim.api.nvim_create_augroup("0x96fDarker", { clear = true }),
            pattern = "0x96f",
            callback = apply_darker,
        })
        require("0x96f").setup({})
        ColorMyPencils()
    end,
}
