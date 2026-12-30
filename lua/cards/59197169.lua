card(59197169, "Yami", function(c)
  c:activate{ description = "Activate as a Field Spell." }
  c:continuous{
    range = {"field"}, stat = {atk = 200, def = 200},
    description = "All Fiend and Spellcaster monsters gain 200 ATK/DEF.",
    appliesTo = function(g, t) return t.location == "monster" and t.faceUp and (t.race == "Fiend" or t.race == "Spellcaster") end,
  }
  c:continuous{
    range = {"field"}, stat = {atk = -200, def = -200},
    description = "All Fairy monsters lose 200 ATK/DEF.",
    appliesTo = function(g, t) return t.location == "monster" and t.faceUp and t.race == "Fairy" end,
  }
end)
