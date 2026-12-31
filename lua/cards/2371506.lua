-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(2371506, "Xyz Reflect", function(c)
  c:activate{
    range = { "set" },
    speed = 3,
    description = "When a Spell Card, Trap Card, or monster effect is activated that targets a face-up Xyz Monster(s) on the field: Negate the activation, and if you do, destroy it, then inflict 800 damage to your opponent.",
    operation = function(g)
      kit.op(g, { op = "negate", destroy = true })
      kit.op(g, { op = "destroy", sel = { t = "target", n = { min = 1, max = 99, all = true } } })
      kit.op(g, { op = "damage", n = 800, who = "opponent" })
    end,
  }
end)
