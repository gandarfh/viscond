-- Diagnósticos e LSP. Sign/VirtualText/Floating/VirtualLines linkam para
-- Diagnostic<Severity> por padrão no Neovim, então só os base são definidos.
return function(c, o)
  return {
    DiagnosticError = { fg = c.error_red },
    DiagnosticWarn = { fg = c.warning_orange },
    DiagnosticInfo = { fg = c.info_yellow },
    DiagnosticHint = { fg = c.hint_blue },
    DiagnosticOk = { fg = c.success_green },
    DiagnosticUnderlineError = { undercurl = true, sp = c.error_red },
    DiagnosticUnderlineWarn = { undercurl = true, sp = c.warning_orange },
    DiagnosticUnderlineInfo = { undercurl = true, sp = c.info_yellow },
    DiagnosticUnderlineHint = { undercurl = true, sp = c.hint_blue },
    DiagnosticUnderlineOk = { undercurl = true, sp = c.success_green },
    DiagnosticDeprecated = { strikethrough = true, sp = c.gray },
    DiagnosticUnnecessary = { fg = c.gray },

    LspReferenceText = { bg = c.dark },
    LspReferenceRead = { bg = c.dark },
    LspReferenceWrite = { bg = c.dark },
    LspInlayHint = { fg = c.nontext },
    LspCodeLens = { fg = c.context, italic = true },
    LspCodeLensSeparator = { fg = c.context, italic = true },
    LspSignatureActiveParameter = { fg = c.orange, bold = true },
  }
end
