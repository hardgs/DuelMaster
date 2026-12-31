-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(10651797, "Swallow Flip", function(c)
  c:activate{
    range = { "set" },
    speed = 3,
    description = "Negate the activation of an Effect Monster's effect that activates when a monster is Special Summoned (including itself), and destroy it.",
    operation = function(g)
      kit.op(g, { op = "negate", destroy = true })
      kit.op(g, { op = "destroy", sel = { t = "target", n = { min = 1, max = 99, all = true } } })
    end,
  }
end)
