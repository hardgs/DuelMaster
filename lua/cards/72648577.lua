-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(72648577, "D/D/D Human Resources", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 2,
    description = "Shuffle 3 cards into the Deck (any combination of \"D/D\" monsters in your hand, field, or Graveyard, and/or \"D/D\" cards in your Pendulum Zone), then you can add 2 \"D/D\" monsters from your Deck to your hand.",
    operation = function(g)
      kit.op(g, { op = "toDeck", sel = { t = "cards", who = "both", where = "field", filter = {}, n = { min = 3, max = 3 } }, pos = "shuffle" })
      kit.op(g, { op = "add", sel = { t = "search", who = "me", where = "deck", filter = { names = { "d/d" }, kind = "monster" }, n = { min = 2, max = 2 } }, reveal = true })
    end,
  }
end)
