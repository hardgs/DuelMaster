-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(21237481, "Type Zero Magic Crusher", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 2,
    description = "Discard 1 Spell Card from your hand to inflict 500 points of damage to your opponent's Life Points.",
    operation = function(g)
      kit.op(g, { op = "discard", n = 1, filter = { kind = "spell" } })
    end,
  }
end)
