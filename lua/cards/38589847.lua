-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(38589847, "Advance Force", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 1,
    description = "You can Tribute 1 Level 5 or higher monster to Tribute Summon a Level 7 or higher monster.",
    operation = function(g)
      kit.op(g, { op = "tribute", sel = { t = "cards", who = "both", where = "monster", filter = { kind = "monster", levelMin = 5 }, n = { min = 1, max = 1 } } })
    end,
  }
end)
