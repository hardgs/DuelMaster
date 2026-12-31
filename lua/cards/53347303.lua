-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(53347303, "Blue-Eyes Shining Dragon", function(c)
  c:quick{
    range = { "monster" },
    speed = 3,
    description = "When a card or effect is activated that targets this card (Quick Effect): You can negate that effect.",
    condition = function(g) return (g.chainLink ~= nil) end,
    operation = function(g)
      kit.op(g, { op = "negate" })
    end,
  }
end)
