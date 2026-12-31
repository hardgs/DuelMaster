-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(33746252, "Majesty's Fiend", function(c)
  c:ignition{
    range = { "monster" },
    speed = 1,
    description = "Cannot be Special Summoned. Neither player can activate monster effects.",
    operation = function(g)
      kit.op(g, { op = "lock", who = "both", dur = "end_turn" })
    end,
  }
end)
