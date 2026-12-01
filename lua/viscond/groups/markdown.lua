-- Os grupos "@...markdown.markdown" e "@spell.in.*" vêm das queries custom em
-- ~/.config/nvim/queries/markdown/highlights.scm.
return function(c, o)
  return {
    ["@keyword.directive.markdown"] = { fg = c.context },
    ["@markup.quote.markdown"] = { fg = c.context },
    ["@punctuation.special.markdown"] = { fg = c.context },
    ["@markup.raw.block.markdown"] = { fg = c.gray },
    ["@label.markdown"] = { fg = c.context },

    ["@markup.list.markdown"] = { fg = c.yellow_orange },
    ["@spell.in.list.markdown"] = { fg = c.light_gray },
    ["@markup.list.unchecked.markdown"] = { fg = c.yellow_orange },
    ["@spell.in.unchecked"] = { fg = c.yellow_orange },
    ["@markup.list.checked.markdown"] = { fg = c.light_green },
    ["@spell.in.checked"] = { fg = c.light_green },

    ["@comment.markdown.markdown"] = { fg = c.gray, italic = o.italic.comments },
    ["@markup.table.header.markdown.markdown"] = { fg = c.accent, bold = true },
    ["@markup.table.cell.markdown.markdown"] = { fg = c.light_gray },
    ["@markup.table.delimiter.markdown.markdown"] = { fg = c.context },
    ["@markup.heading.markdown.markdown"] = { fg = c.tree_sign_change },

    -- syntax legada (sem Treesitter)
    markdownBlockquote = { fg = c.green },
    markdownCode = { fg = c.orange },
    markdownCodeBlock = { fg = c.orange },
    markdownCodeDelimiter = { fg = c.orange },
    markdownH1 = { fg = c.vivid_blue },
    markdownH2 = { fg = c.vivid_blue },
    markdownH3 = { fg = c.vivid_blue },
    markdownH4 = { fg = c.vivid_blue },
    markdownH5 = { fg = c.vivid_blue },
    markdownH6 = { fg = c.vivid_blue },
    markdownHeadingDelimiter = { fg = c.vivid_blue },
    markdownHeadingRule = { fg = c.fg, bold = true },
    markdownId = { fg = c.purple },
    markdownIdDeclaration = { fg = c.blue },
    markdownIdDelimiter = { fg = c.light_gray },
    markdownLinkDelimiter = { fg = c.light_gray },
    markdownBold = { fg = c.blue, bold = true },
    markdownItalic = { italic = true },
    markdownBoldItalic = { fg = c.yellow_orange, bold = true, italic = true },
    markdownListMarker = { fg = c.blue },
    markdownOrderedListMarker = { fg = c.blue },
    markdownRule = { fg = c.accent },
    markdownUrl = { fg = c.cyan, underline = true },
    markdownLinkText = { fg = c.blue },
    markdownFootnote = { fg = c.orange },
    markdownFootnoteDefinition = { fg = c.orange },
    markdownEscape = { fg = c.yellow_orange },
  }
end
