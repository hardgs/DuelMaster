-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(87313164, "Oh F!sh!", function(c)
  c:activate{
    range = { "set" },
    speed = 3,
    description = "When an Effect Monster's effect activates: Shuffle 1 of your banished Fish, Sea Serpent, or Aqua-Type monsters into the Main Deck; negate the activation and destroy it.",
    operation = function(g)
      kit.op(g, { op = "negate", destroy = true })
    end,
  }
end)
