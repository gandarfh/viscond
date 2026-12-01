return function(c, o)
  return {
    IndentBlanklineContextChar = { fg = c.context, },
    IndentBlanklineContextStart = { underline = true, },
    IndentBlanklineChar = { fg = c.dark_gray, },
    IndentBlanklineSpaceChar = { fg = c.cyan_test, },
    IndentBlanklineSpaceCharBlankline = { fg = c.info_yellow, },
  }
end
