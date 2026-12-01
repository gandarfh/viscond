-- Capturas do Treesitter (nvim 0.9+). Só o que difere dos links padrão do
-- Neovim (ex.: @function -> Function) precisa estar aqui. Semantic tokens
-- do LSP (@lsp.type.*) já linkam para estes grupos por padrão.
return function(c, o)
  local it = o.italic
  return {
    ["@variable"] = { fg = c.fg, italic = it.variables },
    ["@variable.builtin"] = { fg = c.cyan },
    ["@variable.parameter"] = { fg = c.light_blue, italic = it.variables },
    ["@variable.parameter.builtin"] = { fg = c.light_blue },
    ["@variable.member"] = { fg = c.fg },
    ["@property"] = { fg = c.light_blue },

    ["@constant.builtin"] = { fg = c.vivid_blue },
    ["@constant.macro"] = { fg = c.cyan },
    ["@module"] = { fg = c.cyan },
    ["@module.builtin"] = { fg = c.cyan },
    ["@label"] = { fg = c.fg },

    ["@string.regexp"] = { fg = c.orange },
    ["@string.escape"] = { fg = c.yellow_orange },
    ["@string.special.symbol"] = { fg = c.light_blue },
    ["@string.special.url"] = { fg = c.orange, underline = true },

    ["@type.builtin"] = { fg = c.blue },
    ["@type.definition"] = { fg = c.cyan },
    ["@attribute"] = { fg = c.cyan },
    ["@attribute.builtin"] = { fg = c.cyan },
    ["@constructor"] = { fg = c.cyan },

    ["@function.builtin"] = { fg = c.yellow, italic = it.functions },
    ["@function.macro"] = { fg = c.yellow, italic = it.functions },

    ["@keyword.return"] = { fg = c.purple, italic = it.keywords },
    ["@keyword.exception"] = { fg = c.purple, italic = it.keywords },
    ["@keyword.import"] = { fg = c.purple, italic = it.keywords },
    ["@keyword.repeat"] = { fg = c.purple, italic = it.keywords },
    ["@keyword.directive"] = { fg = c.purple },

    ["@punctuation.delimiter"] = { fg = c.fg },
    ["@punctuation.bracket"] = { fg = c.fg },
    ["@punctuation.special"] = { fg = c.blue },

    ["@tag.attribute"] = { fg = c.light_blue },
    ["@tag.delimiter"] = { fg = c.gray },
    ["@tag.builtin"] = { fg = c.blue },

    ["@markup.strong"] = { fg = c.blue, bold = true },
    ["@markup.italic"] = { italic = true },
    ["@markup.underline"] = { underline = true },
    ["@markup.strikethrough"] = { strikethrough = true },
    ["@markup.link.label"] = { fg = c.blue },
    ["@markup.link.url"] = { fg = c.cyan, underline = true },
    ["@markup.raw"] = { fg = c.orange },

    -- nvim-treesitter-context
    TreesitterContext = { bg = c.dark },
    TreesitterContextLineNumber = { fg = c.context, bg = c.dark },
    TreesitterContextBottom = { underline = true, sp = c.dark_gray },
  }
end
