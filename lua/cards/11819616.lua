-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(11819616, "Tytannial, Princess of Camellias", function(c)
  c:quick{
    range = { "monster" },
    speed = 3,
    description = "When a card or effect is activated that targets a card(s) on the field (Quick Effect): You can Tribute 1 face-up Plant monster; negate the activation, and if you do, destroy it.",
    condition = function(g) return (g.chainLink ~= nil) end,
    cost = function(g)
      if kit.pay(g, { op = "tribute", n = 1, filter = { race = "Plant", kind = "monster", faceUp = true } }) == false then return false end
      return true
    end,
    operation = function(g)
      kit.op(g, { op = "negate", destroy = true })
      kit.op(g, { op = "destroy", sel = { t = "target", n = { min = 1, max = 99, all = true } } })
    end,
  }
end)
