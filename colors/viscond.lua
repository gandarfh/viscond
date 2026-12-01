-- Segue vim.o.background (o Neovim 0.10+ detecta o fundo do terminal sozinho).
-- Recarrega os módulos para que `:colorscheme viscond` aplique edições no tema.
for name in pairs(package.loaded) do
  if name:match("^viscond") and name ~= "viscond.config" then
    package.loaded[name] = nil
  end
end
require("viscond").load()
