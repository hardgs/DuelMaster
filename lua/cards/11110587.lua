-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(11110587, "That Grass Looks Greener", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 1,
    description = "If you have more cards in your Deck than your opponent does: Send cards from the top of your Deck to the Graveyard so you have the same number of cards in the Deck as your opponent.",
    operation = function(g)
      kit.op(g, { op = "toGrave", sel = { t = "cards", who = "me", where = "deck", filter = {}, n = { min = 1, max = 1 } } })
    end,
  }
end)
