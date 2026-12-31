-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(71466592, "Maryokutai", function(c)
  c:quick{
    range = { "monster" },
    speed = 2,
    description = "During your opponent's turn, when your opponent activates a Spell Card (Quick Effect): You can Tribute this card; negate the activation, and if you do, destroy it.",
    condition = function(g) return (not g.isMyTurn) end,
    cost = function(g)
      if kit.pay(g, { op = "tributeSelf" }) == false then return false end
      return true
    end,
    operation = function(g)
      kit.op(g, { op = "negate", destroy = true })
      kit.op(g, { op = "destroy", sel = { t = "target", n = { min = 1, max = 99, all = true } } })
    end,
  }
end)
