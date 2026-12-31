-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(98476659, "Pot of Sloth", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 1,
    description = "Draw cards equal to the number of cards your opponent controls, then if you drew 2 or more cards, place cards from your hand on the bottom of the Deck in any order, equal to the number you drew -1. For the rest of this turn after this card resolves, you cannot activate \"Pot of Sloth\".",
    operation = function(g)
      kit.op(g, { op = "toDeck", sel = { t = "cards", who = "both", where = "field", filter = {}, n = { min = 1, max = 1 } }, pos = "bottom" })
    end,
  }
end)
