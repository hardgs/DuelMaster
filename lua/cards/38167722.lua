-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(38167722, "Dark Spirit Art - Greed", function(c)
  c:activate{
    range = { "set" },
    speed = 2,
    description = "Tribute 1 DARK monster. Draw 2 cards. Your opponent can negate this effect by revealing 1 Spell Card in their hand.",
    operation = function(g)
      kit.op(g, { op = "tribute", sel = { t = "cards", who = "both", where = "monster", filter = { attribute = "DARK", kind = "monster" }, n = { min = 1, max = 1 } } })
      kit.op(g, { op = "draw", n = 2, who = "me" })
    end,
  }
end)
