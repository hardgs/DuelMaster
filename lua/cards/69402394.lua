-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(69402394, "Dark Scheme", function(c)
  c:activate{
    range = { "set" },
    speed = 2,
    description = "Your opponent can discard 1 card to negate this card's effect, otherwise both players discard 2 cards, then draw 2 cards.",
    operation = function(g)
      kit.op(g, { op = "discard", n = 1, filter = {} })
      kit.op(g, { op = "discard", n = 2, filter = {} })
      kit.op(g, { op = "draw", n = 2, who = "me" })
    end,
  }
end)
