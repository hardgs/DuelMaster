-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(59131526, "Aqua Chorus Round", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 1,
    description = "Banish 1 card from your hand, and if you do, during your next Standby Phase, you can add up to 2 cards with the same name as that banished card from your Deck to your hand. If you activated this card while your opponent controlled no cards, for the rest of this turn you cannot activate cards, or the",
    operation = function(g)
      kit.op(g, { op = "banish", sel = { t = "cards", who = "me", where = "hand", filter = {}, n = { min = 1, max = 1 } } })
      kit.op(g, { op = "add", sel = { t = "search", who = "me", where = "deck", filter = {}, n = { min = 1, max = 2 } }, reveal = true })
    end,
  }
end)
