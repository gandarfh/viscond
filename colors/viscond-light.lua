-- Sempre claro, independente de vim.o.background.
-- Recarrega os módulos para que `:colorscheme viscond` aplique edições no tema.
for name in pairs(package.loaded) do
  if name:match("^viscond") and name ~= "viscond.config" then
    package.loaded[name] = nil
  end
end
require("viscond").load({ background = "light", name = "viscond-light" })
