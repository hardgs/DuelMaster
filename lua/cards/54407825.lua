-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(54407825, "Earthshattering Event", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 1,
    description = "If a card(s) is sent from the Deck to the Graveyard: Target 1 card in either player's Graveyard; shuffle it into the Deck, also neither player can send cards from the Deck to the Graveyard for the rest of this turn.",
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "grave", who = "both", filter = {} })
    end,
    operation = function(g)
      kit.op(g, { op = "toDeck", sel = { t = "target", n = { min = 1, max = 99, all = true } }, pos = "shuffle" })
      kit.op(g, { op = "toGrave", sel = { t = "cards", who = "both", where = "deck", filter = {}, n = { min = 1, max = 1 } } })
    end,
  }
end)
