-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(80678380, "Snake Deity's Command", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 3,
    description = "Activate by showing your opponent 1 \"Venom\" monster in your hand. Negate the activation and effect of an opponent's Spell Card, and destroy it.",
    operation = function(g)
      kit.op(g, { op = "negate", destroy = true })
      kit.op(g, { op = "destroy", sel = { t = "target", n = { min = 1, max = 99, all = true } } })
    end,
  }
end)
