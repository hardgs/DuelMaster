-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(92394653, "Spirit's Invitation", function(c)
  c:activate{
    range = { "set" },
    speed = 2,
    description = "Each time your Spirit monster returns to your hand, select 1 monster on your opponent's side of the field and return it to its owner's hand. Pay 500 Life Points during each of your Standby Phases. If you do not, destroy this card.",
    operation = function(g)
      kit.op(g, { op = "toHand", sel = { t = "target", n = { min = 1, max = 99, all = true } } })
      kit.op(g, { op = "destroy", sel = { t = "self", n = { min = 1, max = 99, all = true } } })
    end,
  }
end)
