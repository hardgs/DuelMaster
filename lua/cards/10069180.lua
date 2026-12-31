-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(10069180, "Spell-Stopping Statute", function(c)
  c:activate{
    range = { "set" },
    speed = 3,
    description = "Activate only when your opponent activates a Continuous Spell Card. Negate the activation and the effect of the card and destroy it.",
    operation = function(g)
      kit.op(g, { op = "negate", destroy = true })
    end,
  }
end)
