card(7089711, "Hane-Hane", function(c)
  c:trigger{
    event = "flipped", range = {"monster"}, mandatory = true,
    description = "FLIP: Return 1 monster on the field to the hand.",
    condition = function(g) return g.event.card == g.card end,
    target = function(g)
      local t = g:selectTargets{ from = g:cards{player = "both", location = "monster"}, title = "Select 1 monster to return to the hand" }
      return #t > 0
    end,
    operation = function(g) g:toHand(g.targets) end,
  }
end)
