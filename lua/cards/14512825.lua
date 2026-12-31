-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(14512825, "Pumpkin Carriage", function(c)
  c:ignition{
    range = { "monster" },
    description = "Your opponent cannot target \"Golden Castle of Stromberg\" you control with card effects, also it cannot be destroyed by card effects.",
    operation = function(g)
      kit.op(g, { op = "addProp", sel = { t = "self", n = { min = 1, max = 99, all = true } }, prop = "indestructible_effect", dur = "end_turn" })
    end,
  }
end)
