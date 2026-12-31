-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(85852291, "Magical Mallet", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 1,
    description = "Shuffle any number of cards from your hand into the Deck, then draw that same number of cards.",
    operation = function(g)
      kit.op(g, { op = "toDeck", sel = { t = "cards", who = "both", where = "field", filter = {}, n = { min = 1, max = 99, all = true } }, pos = "shuffle" })
    end,
  }
end)
