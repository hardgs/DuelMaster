-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(6137095, "Malfunction", function(c)
  c:activate{
    range = { "set" },
    speed = 3,
    description = "Pay 500 Life Points. Negate the activation of a Trap Card and return it to its original position.",
    operation = function(g)
      kit.op(g, { op = "negate" })
    end,
  }
end)
