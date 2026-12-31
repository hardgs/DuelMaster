-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(34545235, "Iron Core Luster", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 3,
    description = "Reveal 1 \"Iron Core of Koa'ki Meiru\" in your hand. Negate the activation of your opponent's Spell or Trap Card, and destroy it.",
    operation = function(g)
      kit.op(g, { op = "negate", destroy = true })
      kit.op(g, { op = "destroy", sel = { t = "target", n = { min = 1, max = 99, all = true } } })
    end,
  }
end)
