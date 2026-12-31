-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(3280747, "Sixth Sense", function(c)
  c:activate{
    range = { "set" },
    speed = 2,
    description = "Declare 2 numbers from 1 to 6, then your opponent rolls a six-sided die, and if the result is one of the numbers you declared, you draw that many cards. Otherwise, send a number of cards from the top of your Deck to the Graveyard equal to the result.",
    operation = function(g)
      kit.op(g, { op = "toGrave", sel = { t = "cards", who = "me", where = "deck", filter = {}, n = { min = 1, max = 1 } } })
    end,
  }
end)
