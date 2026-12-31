-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(15693423, "Evenly Matched", function(c)
  c:trigger{
    range = { "monster", "spell", "field" },
    speed = 2,
    event = "battle_end",
    description = "At the end of the Battle Phase, if your opponent controls more cards than you do: You can make your opponent banish cards from their field face-down so they control the same number of cards as you do. If you control no cards, you can activate this card from your hand.",
    operation = function(g)
      kit.op(g, { op = "banish", sel = { t = "cards", who = "both", where = "field", filter = { faceUp = false }, n = { min = 1, max = 1 } }, faceDown = true })
    end,
  }
end)
