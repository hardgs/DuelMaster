-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(98643358, "Diamond Dust", function(c)
  c:activate{
    range = { "set" },
    speed = 2,
    description = "Destroy as many WATER monsters on the field as possible, then inflict 500 damage to your opponent for each WATER monster destroyed and sent to the Graveyard by this effect.",
    operation = function(g)
      kit.op(g, { op = "destroy", sel = { t = "cards", who = "both", where = "monster", filter = { attribute = "WATER", kind = "monster" }, n = { min = 1, max = 1 } } })
      kit.op(g, { op = "damage", n = 500, who = "opponent" })
    end,
  }
end)
