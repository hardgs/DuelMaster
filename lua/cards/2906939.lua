-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(2906939, "Ashtrashen - Gate to the Worlds Beyond", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 1,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "You can target any number of face-down cards you control; add \"Ashtra\" cards from your Deck to your hand, except Field Spells, each with a different name, equal to the number of those face-down cards, then send those face-down cards to the GY. If you control an \"Ashtra\" monster and a face-down card,",
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 99, all = true }, where = "field", who = "me", filter = { faceUp = false } })
    end,
    operation = function(g)
      kit.op(g, { op = "add", sel = { t = "search", who = "me", where = "deck", filter = { names = { "ashtra" } }, n = { min = 1, max = 1 } }, reveal = true })
      kit.op(g, { op = "toGrave", sel = { t = "cards", who = "both", where = "field", filter = { faceUp = false }, n = { min = 1, max = 1 } } })
      kit.op(g, { op = "toHand", sel = { t = "target", n = { min = 1, max = 99, all = true } } })
    end,
  }
end)
