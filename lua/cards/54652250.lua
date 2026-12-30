card(54652250, "Man-Eater Bug", function(c)
  c:trigger{
    event = "flipped", range = {"monster"}, mandatory = true,
    description = "FLIP: Target 1 monster on the field; destroy it.",
    condition = function(g) return g.event.card == g.card end,
    target = function(g)
      local t = g:selectTargets{ from = g:cards{player = "both", location = "monster"}, title = "Select 1 monster to destroy" }
      return #t > 0
    end,
    operation = function(g) g:destroy(g.targets) end,
  }
end)
