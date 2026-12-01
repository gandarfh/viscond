local M = {}

-- Ordem importa: plugins podem sobrescrever grupos base.
M.modules = {
  "editor",
  "syntax",
  "treesitter",
  "markdown",
  "lsp",
  "barbar",
  "blink",
  "bookmarks",
  "bqf",
  "cmp",
  "dap",
  "dashboard",
  "diffview",
  "gitsigns",
  "ibl",
  "lir",
  "notify",
  "nvim_tree",
  "quickscope",
  "sidekick",
  "telescope",
  "whichkey",
}

---@param opts? { transparent?: boolean, terminal_colors?: boolean, italic?: table }
function M.setup(opts)
  require("viscond.config").set(opts)
end

---@param variant "dark"|"light"
---@return table palette with derived fields
function M.palette(variant)
  local cfg = require("viscond.config").get()
  local c = vim.deepcopy(require("viscond.palette")[variant])
  -- Fundo das janelas "normais": some quando transparent = true.
  c.bg_normal = cfg.transparent and "NONE" or c.bg
  return c, cfg
end

---@param opts? { background?: "dark"|"light", name?: string }
function M.load(opts)
  opts = opts or {}
  if opts.background and vim.o.background ~= opts.background then
    vim.o.background = opts.background
  end
  local variant = vim.o.background == "light" and "light" or "dark"

  vim.cmd("hi clear")
  if vim.fn.exists("syntax_on") == 1 then
    vim.cmd("syntax reset")
  end
  vim.o.termguicolors = true
  vim.g.colors_name = opts.name or "viscond"

  local c, cfg = M.palette(variant)
  for _, name in ipairs(M.modules) do
    for group, spec in pairs(require("viscond.groups." .. name)(c, cfg)) do
      vim.api.nvim_set_hl(0, group, spec)
    end
  end

  if cfg.terminal_colors then
    for i, color in ipairs(require("viscond.palette").ansi[variant]) do
      vim.g["terminal_color_" .. (i - 1)] = color
    end
  end
end

return M
