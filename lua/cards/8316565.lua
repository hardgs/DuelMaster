-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(8316565, "Jolt Counter", function(c)
  c:activate{
    range = { "set" },
    speed = 3,
    description = "During the Battle Phase, when a Spell/Trap Card, or monster effect, is activated while you control a \"Battlin' Boxer\" monster: Negate the activation, and if you do, destroy that card.",
    operation = function(g)
      kit.op(g, { op = "negate", destroy = true })
      kit.op(g, { op = "destroy", sel = { t = "target", n = { min = 1, max = 99, all = true } } })
    end,
  }
end)
