-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(72634965, "Vanity's Ruler", function(c)
  c:ignition{
    range = { "monster" },
    speed = 1,
    description = "Cannot be Special Summoned. Your opponent cannot Special Summon monsters.",
    operation = function(g)
      kit.op(g, { op = "lock", who = "opponent", kind = "summon" })
    end,
  }
end)
