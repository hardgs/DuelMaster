card(29401950, "Bottomless Trap Hole", function(c)
  c:trigger{
    event = {"normal_summoned", "special_summoned"}, range = {"set"}, speed = 2,
    description = "When your opponent summons a monster with 1500 or more ATK: destroy it and banish it.",
    condition = function(g)
      local m = g.eventCard
      return m ~= nil and m.controller ~= g.player and m.atk >= 1500
    end,
    operation = function(g) g:banish(g.eventCard) end,
  }
end)
