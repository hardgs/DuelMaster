-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(42309337, "Counter Counter", function(c)
  c:activate{
    range = { "set" },
    speed = 3,
    description = "Negate the activation of a Counter Trap Card, and destroy it.",
    operation = function(g)
      kit.op(g, { op = "negate", destroy = true })
      kit.op(g, { op = "destroy", sel = { t = "target", n = { min = 1, max = 99, all = true } } })
    end,
  }
end)
