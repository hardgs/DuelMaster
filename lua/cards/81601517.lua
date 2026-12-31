-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(81601517, "Gemini Counter", function(c)
  c:activate{
    range = { "set" },
    speed = 3,
    description = "Change 1 face-up Gemini monster you control to face-down Defense Position and negate the activation of an opponent's Spell Card, and destroy it.",
    operation = function(g)
      kit.op(g, { op = "changePos", sel = { t = "cards", who = "me", where = "monster", filter = { kind = "monster", faceUp = true }, n = { min = 1, max = 1 } }, pos = "facedown" })
      kit.op(g, { op = "negate", destroy = true })
      kit.op(g, { op = "destroy", sel = { t = "target", n = { min = 1, max = 99, all = true } } })
    end,
  }
end)
