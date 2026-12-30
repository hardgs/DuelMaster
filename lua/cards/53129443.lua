card(53129443, "Dark Hole", function(c)
  c:activate{
    description = "Destroy all monsters on the field.",
    condition = function(g) return #g:cards{player = "both", location = "monster"} > 0 end,
    operation = function(g) g:destroy(g:cards{player = "both", location = "monster"}) end,
  }
end)
