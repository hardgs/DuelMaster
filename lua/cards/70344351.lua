-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(70344351, "Riryoku Field", function(c)
  c:activate{
    range = { "set" },
    speed = 3,
    description = "When a Spell Card that targets exactly 1 monster on the field (and no other cards) is activated: Negate the activation, and if you do, destroy it.",
    operation = function(g)
      kit.op(g, { op = "negate", destroy = true })
      kit.op(g, { op = "destroy", sel = { t = "target", n = { min = 1, max = 99, all = true } } })
    end,
  }
end)
