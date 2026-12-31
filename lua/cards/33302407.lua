-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(33302407, "Poison Chain", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 1,
    description = "During the End Phase of your turn, if you did not attack, you can make your opponent send cards equal to the number of face-up \"Iron Chain\" monsters you control from the top of their Deck to the Graveyard.",
    operation = function(g)
      kit.op(g, { op = "toGrave", sel = { t = "cards", who = "me", where = "deck", filter = { names = { "iron chain" }, kind = "monster", faceUp = true }, n = { min = 1, max = 1 } } })
    end,
  }
end)
