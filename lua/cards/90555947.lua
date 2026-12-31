-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(90555947, "Naturia Gaiastrio", function(c)
  c:quick{
    range = { "hand" },
    speed = 2,
    description = "when a card or effect is activated that targets exactly 1 card on the field (and no other cards): You can send 1 card from your hand to the Graveyard; negate the activation, and if you do, destroy that card.",
    cost = function(g)
      if kit.pay(g, { op = "sendFrom", from = "hand", n = 1, filter = {} }) == false then return false end
      return true
    end,
    operation = function(g)
      kit.op(g, { op = "negate", destroy = true })
      kit.op(g, { op = "destroy", sel = { t = "target", n = { min = 1, max = 99, all = true } } })
    end,
  }
end)
