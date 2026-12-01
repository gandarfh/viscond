return function(c, o)
  return {
    GitSignsAdd = { fg = c.sign_add },
    GitSignsChange = { fg = c.sign_change },
    GitSignsDelete = { fg = c.sign_delete },
    -- O padrão do gitsigns linka para NonText.
    GitSignsCurrentLineBlame = { fg = c.nontext },
    -- O padrão do gitsigns linka para TermCursor (reverse).
    GitSignsAddInline = { bg = c.diff_add_inline },
    GitSignsChangeInline = { bg = c.diff_text },
    GitSignsDeleteInline = { bg = c.diff_delete_inline },
  }
end
