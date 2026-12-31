-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(2956282, "Naturia Barkion", function(c)
  c:quick{
    range = { "grave" },
    speed = 2,
    description = "when a Trap Card is activated: You can banish 2 cards from your Graveyard; negate the activation, and if you do, destroy it.",
    cost = function(g)
      if kit.pay(g, { op = "banishFrom", from = "grave", n = 2, filter = {} }) == false then return false end
      return true
    end,
    operation = function(g)
      kit.op(g, { op = "negate", destroy = true })
      kit.op(g, { op = "destroy", sel = { t = "target", n = { min = 1, max = 99, all = true } } })
    end,
  }
end)
