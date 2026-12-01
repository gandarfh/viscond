local M = {}

local defaults = {
  transparent = false,
  -- Define vim.g.terminal_color_0..15 para :terminal (toggleterm etc.)
  terminal_colors = true,
  italic = {
    comments = true,
    keywords = false,
    functions = false,
    variables = false,
  },
}

local user = {}

-- Opções antigas via vim.g, mantidas por compatibilidade com o README antigo.
local function legacy()
  local function flag(key)
    local v = vim.g[key]
    if v == nil then
      return nil
    end
    return v ~= 0 and v ~= false
  end
  return {
    transparent = flag("transparent_background"),
    italic = {
      comments = flag("italic_comments"),
      keywords = flag("italic_keywords"),
      functions = flag("italic_function"),
      variables = flag("italic_variables"),
    },
  }
end

function M.set(opts)
  user = opts or {}
end

function M.get()
  return vim.tbl_deep_extend("force", defaults, legacy(), user)
end

return M
