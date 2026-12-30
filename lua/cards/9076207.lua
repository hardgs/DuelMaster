card(9076207, "Armed Ninja", function(c)
  c:trigger{
    event = "flipped", range = {"monster"}, mandatory = true,
    description = "FLIP: Destroy 1 Spell Card on the field.",
    condition = function(g) return g.event.card == g.card end,
    target = function(g)
      local t = g:selectTargets{ from = g:cards{player = "both", location = {"spell", "field"}, filter = function(x) return x:isSpell() end}, title = "Select 1 Spell to destroy" }
      return #t > 0
    end,
    operation = function(g) g:destroy(g.targets) end,
  }
end)
