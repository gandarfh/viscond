return function(c, o)
  return {
    -- nvim-notify exige um bg aqui quando Normal é transparente.
    NotifyBackground = { bg = c.bg },
    NotifyERRORBorder = { fg = c.notify_error_border },
    NotifyWARNBorder = { fg = c.notify_warn_border },
    NotifyINFOBorder = { fg = c.notify_info_border },
    NotifyDEBUGBorder = { fg = c.gray },
    NotifyTRACEBorder = { fg = c.notify_trace_border },
    NotifyERRORIcon = { fg = c.error_red },
    NotifyWARNIcon = { fg = c.warning_orange },
    NotifyINFOIcon = { fg = c.ui4_blue },
    NotifyDEBUGIcon = { fg = c.gray },
    NotifyTRACEIcon = { fg = c.ui_purple },
    NotifyERRORTitle = { fg = c.error_red },
    NotifyWARNTitle = { fg = c.warning_orange },
    NotifyINFOTitle = { fg = c.ui4_blue },
    NotifyDEBUGTitle = { fg = c.gray },
    NotifyTRACETitle = { fg = c.ui_purple },
  }
end
