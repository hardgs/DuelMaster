-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(98927491, "Ambulance Rescueroid", function(c)
  c:ignition{
    range = { "monster" },
    limit = { count = 1, per = "turn", scope = "name" },
    description = "when a monster on your side of the field is destroyed by battle and sent to the Graveyard, you can Special Summon that monster in Defense Position.",
    operation = function(g)
      kit.op(g, { op = "summon", sel = { t = "target", n = { min = 1, max = 99, all = true } }, pos = "defense" })
    end,
  }
end)
