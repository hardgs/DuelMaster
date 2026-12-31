-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(51852507, "Rose Archer", function(c)
  c:quick{
    range = { "hand" },
    speed = 2,
    description = "when your opponent activates a Trap Card while you control a Plant-Type monster: You can send this card from your hand to the Graveyard; negate the activation, and if you do, destroy it.",
    cost = function(g)
      if kit.pay(g, { op = "sendSelfGrave" }) == false then return false end
      return true
    end,
    operation = function(g)
      kit.op(g, { op = "negate", destroy = true })
      kit.op(g, { op = "destroy", sel = { t = "target", n = { min = 1, max = 99, all = true } } })
    end,
  }
end)
