-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(25163248, "Chronomaly Mayan Machine", function(c)
  c:ignition{
    range = { "monster" },
    speed = 1,
    description = "This card can be treated as 2 Tributes for the Tribute Summon of a Machine-Type monster.",
    operation = function(g)
      kit.op(g, { op = "tribute", sel = { t = "cards", who = "both", where = "monster", filter = { race = "Machine", kind = "monster" }, n = { min = 1, max = 1 } } })
    end,
  }
end)
