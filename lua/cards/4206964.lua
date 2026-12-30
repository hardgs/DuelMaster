card(4206964, "Trap Hole", function(c)
  c:trigger{
    event = {"normal_summoned", "flip_summoned"}, range = {"set"}, speed = 2,
    description = "When your opponent Normal or Flip Summons a monster with 1000 or more ATK: destroy it.",
    condition = function(g)
      local m = g.eventCard
      return m ~= nil and m.controller ~= g.player and m.atk >= 1000
    end,
    operation = function(g) g:destroy(g.eventCard) end,
  }
end)
