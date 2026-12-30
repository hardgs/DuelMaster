card(56594520, "Gaia Power", function(c)
  c:activate{ description = "Activate as a Field Spell." }
  c:continuous{
    range = {"field"}, stat = {atk = 500, def = -400},
    description = "All EARTH monsters gain 500 ATK and lose 400 DEF.",
    appliesTo = function(g, t) return t.location == "monster" and t.faceUp and t.attribute == "EARTH" end,
  }
end)
