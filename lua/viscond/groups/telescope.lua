return function(c, o)
  return {
    TelescopeBorder = { fg = c.context, bg = c.bg_normal },
    TelescopeTitle = { fg = c.blue, bold = true },
    TelescopePromptPrefix = { fg = c.blue },
    TelescopeSelection = { fg = c.yellow },
    TelescopeSelectionCaret = { fg = c.yellow },
    TelescopeMultiSelection = { fg = c.magenta },
    TelescopeMatching = { bg = c.search_orange, bold = true },
  }
end
