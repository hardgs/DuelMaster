card(87430998, "Forest", function(c)
  c:activate{ description = "Activate as a Field Spell." }
  c:continuous{
    range = {"field"}, stat = {atk = 200, def = 200},
    description = "All Insect, Beast, Plant and Beast-Warrior monsters gain 200 ATK/DEF.",
    appliesTo = function(g, t)
      return t.location == "monster" and t.faceUp and (t.race == "Insect" or t.race == "Beast" or t.race == "Plant" or t.race == "Beast-Warrior")
    end,
  }
end)
