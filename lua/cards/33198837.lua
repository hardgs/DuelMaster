-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(33198837, "Naturia Beast", function(c)
  c:quick{
    range = { "monster" },
    speed = 3,
    description = "When a Spell Card is activated (Quick Effect): You can send the top 2 cards of your Deck to the GY; negate the activation, and if you do, destroy it.",
    condition = function(g) return (g.chainLink ~= nil) end,
    operation = function(g)
      kit.op(g, { op = "negate", destroy = true })
      kit.op(g, { op = "destroy", sel = { t = "target", n = { min = 1, max = 99, all = true } } })
    end,
  }
end)
