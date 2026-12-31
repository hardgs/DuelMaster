-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(29735721, "Spell Vanishing", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 3,
    description = "Discard 2 cards from your hand. Negate the activation of a Spell Card and destroy it. Also, look at your opponent's hand and Deck and if you find any Spell Cards of the same name as the destroyed Spell Card, send all of them to the Graveyard.",
    operation = function(g)
      kit.op(g, { op = "discard", n = 2, filter = {} })
      kit.op(g, { op = "negate", destroy = true })
      kit.op(g, { op = "toGrave", sel = { t = "cards", who = "both", where = "field", filter = {}, n = { min = 1, max = 99, all = true } } })
    end,
  }
end)
