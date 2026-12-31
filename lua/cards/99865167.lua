-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(99865167, "Wind Effigy", function(c)
  c:ignition{
    range = { "monster" },
    speed = 1,
    description = "This card can be treated as 2 Tributes for the Tribute Summon of a WIND Normal Monster.",
    operation = function(g)
      kit.op(g, { op = "tribute", sel = { t = "cards", who = "both", where = "monster", filter = { attribute = "WIND", kind = "monster", isNormal = true }, n = { min = 1, max = 1 } } })
    end,
  }
end)
