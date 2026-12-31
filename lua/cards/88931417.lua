-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(88931417, "Gatling Ogre", function(c)
  c:ignition{
    range = { "monster" },
    limit = { count = 1, per = "turn", scope = "name" },
    description = "You can send any number of face-down cards from your Spell & Trap Zone to the GY; inflict 800 damage to your opponent for each card sent to the GY, also your opponent takes no effect damage from non-Fiend monsters' effects for the rest of this turn.",
    operation = function(g)
      kit.op(g, { op = "damage", n = 800, who = "opponent" })
    end,
  }
  c:ignition{
    range = { "monster" },
    limit = { count = 1, per = "turn", scope = "name" },
    description = "when this card is targeted for an attack: You can inflict 500 damage to your opponent for each Attack Position monster they control, then end the Battle Phase.",
    operation = function(g)
      kit.op(g, { op = "damage", n = 500, who = "opponent" })
    end,
  }
end)
