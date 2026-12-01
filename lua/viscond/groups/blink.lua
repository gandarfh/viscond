-- blink.cmp. Menu/seleção/doc linkam para Pmenu/PmenuSel/NormalFloat por padrão.
return function(c, o)
  local hl = {
    BlinkCmpMenuBorder = { link = "FloatBorder" },
    BlinkCmpDocBorder = { link = "FloatBorder" },
    BlinkCmpDocSeparator = { fg = c.dark },
    BlinkCmpSignatureHelpBorder = { link = "FloatBorder" },
    BlinkCmpLabelMatch = { fg = c.vivid_blue, bold = true },
    BlinkCmpLabelDeprecated = { fg = c.gray, strikethrough = true },
    BlinkCmpGhostText = { fg = c.nontext },
  }
  for kind, color in pairs(require("viscond.kinds")(c)) do
    hl["BlinkCmpKind" .. kind] = { fg = color }
  end
  return hl
end
