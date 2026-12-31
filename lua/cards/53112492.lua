-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(53112492, "Anti-Spell", function(c)
  c:activate{
    range = { "set" },
    speed = 3,
    description = "Remove 2 Spell Counters on your side of the field to negate the activation of a Spell Card and destroy it.",
    operation = function(g)
      kit.op(g, { op = "negate", destroy = true })
    end,
  }
end)
