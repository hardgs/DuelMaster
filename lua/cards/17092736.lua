-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(17092736, "Ancient Telescope", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 1,
    description = "See the top 5 cards of your opponent's Deck. Return the cards to the Deck in the same order.",
    operation = function(g)
      kit.op(g, { op = "toDeck", sel = { t = "target", n = { min = 1, max = 99, all = true } }, pos = "shuffle" })
    end,
  }
end)
