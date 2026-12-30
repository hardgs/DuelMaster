card(12580477, "Raigeki", function(c)
  c:activate{
    description = "Destroy all monsters your opponent controls.",
    condition = function(g) return #g:monsters(g.opponent) > 0 end,
    operation = function(g) g:destroy(g:monsters(g.opponent)) end,
  }
end)
