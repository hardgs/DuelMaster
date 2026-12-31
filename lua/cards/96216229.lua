-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(96216229, "Gladiator Beast War Chariot", function(c)
  c:activate{
    range = { "set" },
    speed = 3,
    description = "When an Effect Monster's effect is activated, if you control a face-up \"Gladiator Beast\" monster: Negate the activation and destroy it.",
    operation = function(g)
      kit.op(g, { op = "negate", destroy = true })
    end,
  }
end)
