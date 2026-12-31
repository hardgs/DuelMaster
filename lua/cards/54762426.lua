-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(54762426, "Treasure Map", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 2,
    description = "Draw 2 cards from your Deck and discard 1 card from your hand.",
    operation = function(g)
      kit.op(g, { op = "draw", n = 2, who = "me" })
      kit.op(g, { op = "discard", n = 1, filter = {} })
    end,
  }
end)
