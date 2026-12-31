-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(6260554, "Do a Barrel Roll", function(c)
  c:activate{
    range = { "set" },
    speed = 3,
    description = "When a Spell Card, Trap Card, or monster effect is activated: Tribute all \"Mecha Phantom Beast Tokens\" you control; negate the activation, and if you do, destroy it.",
    operation = function(g)
      kit.op(g, { op = "negate", destroy = true })
      kit.op(g, { op = "destroy", sel = { t = "target", n = { min = 1, max = 99, all = true } } })
    end,
  }
end)
