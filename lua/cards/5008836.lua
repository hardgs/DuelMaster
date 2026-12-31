-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(5008836, "Exodia, the Legendary Defender", function(c)
  c:ignition{
    range = { "monster" },
    description = "You can Tribute 5 monsters to Tribute Summon (but not Set) this card.",
    operation = function(g)
      kit.op(g, { op = "tribute", sel = { t = "cards", who = "both", where = "monster", filter = { kind = "monster" }, n = { min = 1, max = 5 } } })
    end,
  }
end)
