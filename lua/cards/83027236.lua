-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(83027236, "Light of Destruction", function(c)
  c:activate{
    range = { "set" },
    speed = 2,
    description = "When an opponent's card effect sends a card(s) from their Deck to the Graveyard, send the top 3 cards of their Deck to the Graveyard.",
    operation = function(g)
      kit.op(g, { op = "toGrave", sel = { t = "cards", who = "both", where = "deck", filter = {}, n = { min = 1, max = 1 } } })
    end,
  }
end)
