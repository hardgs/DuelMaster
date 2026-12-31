-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(81066751, "Divine Punishment", function(c)
  c:activate{
    range = { "set" },
    speed = 3,
    description = "When a Spell/Trap Card, or monster effect, is activated, while \"The Sanctuary in the Sky\" is on the field: Negate the activation, and if you do, destroy it.",
    operation = function(g)
      kit.op(g, { op = "negate", destroy = true })
      kit.op(g, { op = "destroy", sel = { t = "target", n = { min = 1, max = 99, all = true } } })
    end,
  }
end)
