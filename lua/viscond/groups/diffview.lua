-- Os demais grupos do diffview linkam para diffAdded/diffChanged/diffRemoved.
return function(c, o)
  return {
    DiffviewNormal = { fg = c.gray, bg = c.alt_bg },
    DiffviewWinSeparator = { fg = c.dark, bg = c.bg_normal },
    DiffviewStatusAdded = { fg = c.sign_add },
    DiffviewStatusModified = { fg = c.sign_change },
    DiffviewStatusRenamed = { fg = c.sign_change },
    DiffviewStatusDeleted = { fg = c.sign_delete },
    DiffviewFilePanelInsertions = { fg = c.sign_add },
    DiffviewFilePanelDeletions = { fg = c.sign_delete },
  }
end
