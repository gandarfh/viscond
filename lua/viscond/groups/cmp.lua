return function(c, o)
  local hl = {
    CmpItemAbbr = { fg = c.light_gray },
    CmpItemAbbrDeprecated = { fg = c.gray, strikethrough = true },
    CmpItemAbbrMatch = { fg = c.ui3_blue },
    CmpItemAbbrMatchFuzzy = { fg = c.ui3_blue },
    CmpItemMenu = { fg = c.gray },
  }
  for kind, color in pairs(require("viscond.kinds")(c)) do
    hl["CmpItemKind" .. kind] = { fg = color }
  end
  return hl
end
