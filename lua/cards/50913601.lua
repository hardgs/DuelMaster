card(50913601, "Mountain", function(c)
  c:activate{ description = "Activate as a Field Spell." }
  c:continuous{
    range = {"field"}, stat = {atk = 200, def = 200},
    description = "All Dragon, Winged Beast and Thunder monsters gain 200 ATK/DEF.",
    appliesTo = function(g, t)
      return t.location == "monster" and t.faceUp and (t.race == "Dragon" or t.race == "Winged Beast" or t.race == "Thunder")
    end,
  }
end)
