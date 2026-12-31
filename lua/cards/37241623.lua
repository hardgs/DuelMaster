-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(37241623, "Heraldry Record", function(c)
  c:activate{
    range = { "set" },
    speed = 3,
    description = "When an effect of your opponent's Xyz Monster is activated by detaching its own Xyz Material(s): Negate the activation, and if you do, destroy it.",
    operation = function(g)
      kit.op(g, { op = "negate", destroy = true })
      kit.op(g, { op = "destroy", sel = { t = "target", n = { min = 1, max = 99, all = true } } })
    end,
  }
end)
