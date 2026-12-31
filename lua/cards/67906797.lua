-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(67906797, "The Great Noodle Inversion", function(c)
  c:activate{
    range = { "set" },
    speed = 2,
    description = "Add the bottom card of your Deck to your hand, then take 1 card from your Deck, shuffle, and place that card on the bottom of the Deck.",
    operation = function(g)
      kit.op(g, { op = "toDeck", sel = { t = "target", n = { min = 1, max = 99, all = true } }, pos = "bottom" })
    end,
  }
end)
