return function(c, o)
  return {
    WhichKey = { fg = c.purple },
    WhichKeySeparator = { fg = c.green },
    WhichKeyGroup = { fg = c.blue },
    WhichKeyDesc = { fg = c.light_blue },
    -- WhichKeyFloat (v1/v2) e WhichKeyNormal/Border (v3)
    WhichKeyFloat = { bg = c.dark },
    WhichKeyNormal = { bg = c.dark },
    WhichKeyBorder = { fg = c.context, bg = c.dark },
  }
end
