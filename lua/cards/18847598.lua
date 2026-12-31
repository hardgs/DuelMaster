-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(18847598, "Advanced Crystal Beast Amber Mammoth", function(c)
  c:quick{
    range = { "monster" },
    speed = 3,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "when your opponent activates a card or effect that targets your \"Advanced Crystal Beast\" card(s) or \"Advanced Dark\" (Quick Effect): You can negate the activation.",
    condition = function(g) return (g.chainLink ~= nil and g.chainLink.player ~= g.player) end,
    operation = function(g)
      kit.op(g, { op = "negate" })
    end,
  }
end)
