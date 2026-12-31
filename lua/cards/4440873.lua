-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(4440873, "Drastic Drop Off", function(c)
  c:activate{
    range = { "set" },
    speed = 3,
    description = "When your opponent adds a card(s) from their Deck to their hand, including drawing: They must discard 1 of those cards.",
    operation = function(g)
      kit.op(g, { op = "discard", n = 1, filter = {} })
    end,
  }
end)
