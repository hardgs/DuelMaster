-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(20470500, "Armed Sea Hunter", function(c)
  c:trigger{
    range = { "monster", "spell", "field" },
    speed = 1,
    event = "battle_end",
    mandatory = true,
    description = "After damage calculation, if this card battles an Effect Monster: Negate the effects of that monster (including in the Graveyard).",
    operation = function(g)
      kit.op(g, { op = "addProp", sel = { t = "event", n = { min = 1, max = 99, all = true } }, prop = "negated_effects", dur = "permanent" })
    end,
  }
  c:ignition{
    range = { "monster" },
    description = "If this card would be destroyed, you can destroy 1 face-up Level 3 or lower WATER monster you control instead.",
    operation = function(g)
      kit.op(g, { op = "destroy", sel = { t = "cards", who = "me", where = "monster", filter = { attribute = "WATER", kind = "monster", levelMax = 3, faceUp = true }, n = { min = 1, max = 1 } } })
    end,
  }
end)
