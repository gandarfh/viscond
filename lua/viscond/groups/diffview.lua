return function(c, o)
  return {
    DiffViewNormal = { fg = c.gray, bg = c.alt_bg, },
    DiffviewStatusAdded = { fg = c.sign_add, },
    DiffviewStatusModified = { fg = c.sign_change, },
    DiffviewStatusRenamed = { fg = c.sign_change, },
    DiffviewStatusDeleted = { fg = c.sign_delete, },
    DiffviewFilePanelInsertion = { fg = c.sign_add, },
    DiffviewFilePanelDeletion = { fg = c.sign_delete, },
    DiffviewVertSplit = { bg = c.bg, },
  }
end
