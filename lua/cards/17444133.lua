-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(17444133, "Kaiser Sea Horse", function(c)
  c:ignition{
    range = { "monster" },
    speed = 1,
    description = "This card can be treated as 2 Tributes for the Tribute Summon of a LIGHT monster.",
    operation = function(g)
      kit.op(g, { op = "tribute", sel = { t = "cards", who = "both", where = "monster", filter = { attribute = "LIGHT", kind = "monster" }, n = { min = 1, max = 1 } } })
    end,
  }
end)
