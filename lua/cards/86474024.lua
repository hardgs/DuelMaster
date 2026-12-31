-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(86474024, "United Front", function(c)
  c:activate{
    range = { "set" },
    speed = 3,
    description = "When a Trap Card is activated while you control 2 or more face-up monsters with the same Level: Negate the activation and destroy it.",
    condition = function(g) return (g.chainLink ~= nil) end,
    operation = function(g)
      kit.op(g, { op = "negate", destroy = true })
    end,
  }
end)
