-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(56532353, "Neo Blue-Eyes Ultimate Dragon", function(c)
  c:quick{
    range = { "grave" },
    speed = 2,
    description = "when a card or effect is activated that targets a \"Blue-Eyes\" monster(s) you control: You can banish this card from your Graveyard; negate the activation, and if you do, destroy that card.",
    cost = function(g)
      if kit.pay(g, { op = "banishSelf" }) == false then return false end
      return true
    end,
    operation = function(g)
      kit.op(g, { op = "negate", destroy = true })
      kit.op(g, { op = "destroy", sel = { t = "target", n = { min = 1, max = 99, all = true } } })
    end,
  }
end)
