return function(c, o)
  return {
    StatusLine = { fg = c.alt_bg, bg = c.gray, },
    StatusLineNC = { fg = c.alt_bg, bg = c.gray, },
    StatusLineSeparator = { fg = c.alt_bg, },
    StatusLineTerm = { fg = c.alt_bg, },
    StatusLineTermNC = { fg = c.alt_bg, },
  }
end
