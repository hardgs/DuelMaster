-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(76214441, "Lifeforce Harmonizer", function(c)
  c:quick{
    range = { "monster" },
    speed = 3,
    description = "When your opponent activates a card's effect that inflicts damage, you can discard this card to negate its activation and destroy it.",
    condition = function(g) return (g.chainLink ~= nil and g.chainLink.player ~= g.player) end,
    operation = function(g)
      kit.op(g, { op = "destroy", sel = { t = "target", n = { min = 1, max = 99, all = true } } })
    end,
  }
end)
