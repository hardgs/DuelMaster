-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(88619463, "Sorcerer of Dark Magic", function(c)
  c:quick{
    range = { "monster" },
    speed = 2,
    description = "when a Trap Card is activated: You can negate the activation, and if you do, destroy it.",
    operation = function(g)
      kit.op(g, { op = "negate", destroy = true })
      kit.op(g, { op = "destroy", sel = { t = "target", n = { min = 1, max = 99, all = true } } })
    end,
  }
end)
