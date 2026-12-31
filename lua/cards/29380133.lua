-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(29380133, "Yado Karu", function(c)
  c:ignition{
    range = { "hand" },
    description = "When this card is changed from Attack Position to Defense Position, you can place any number of cards from your hand at the bottom of your Deck in any order you desire.",
    operation = function(g)
      kit.op(g, { op = "toDeck", sel = { t = "cards", who = "both", where = "field", filter = {}, n = { min = 1, max = 99, all = true } }, pos = "bottom" })
    end,
  }
end)
