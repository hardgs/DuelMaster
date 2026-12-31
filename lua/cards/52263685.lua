-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(52263685, "Peeking Goblin", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 1,
    description = "Your opponent reveals the top 3 cards of their Deck. Choose one to place on the bottom of the Deck and place the other two on top of the Deck in any order.",
    operation = function(g)
      kit.op(g, { op = "toDeck", sel = { t = "cards", who = "both", where = "deck", filter = { excludeSelf = true }, n = { min = 1, max = 1 } }, pos = "bottom" })
    end,
  }
end)
