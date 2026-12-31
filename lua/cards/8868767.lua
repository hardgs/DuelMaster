-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(8868767, "Dice It", function(c)
  c:activate{
    range = { "set" },
    speed = 2,
    description = "Roll a six-sided die. Apply this effect, depending on whose turn it is.\n\u{25cf} During your turn: Banish cards from your GY equal to the result. Then, if the result was 1, send 6 cards from the top of your Deck to the GY.\n\u{25cf} During your opponent's turn: Send cards from the top of your Deck to the GY equal ",
    operation = function(g)
      kit.op(g, { op = "banish", sel = { t = "cards", who = "me", where = "grave", filter = {}, n = { min = 1, max = 1 } } })
      kit.op(g, { op = "toGrave", sel = { t = "cards", who = "me", where = "deck", filter = {}, n = { min = 6, max = 6 } } })
      kit.op(g, { op = "toGrave", sel = { t = "cards", who = "me", where = "deck", filter = {}, n = { min = 1, max = 1 } } })
      kit.op(g, { op = "banish", sel = { t = "cards", who = "me", where = "grave", filter = {}, n = { min = 1, max = 1 } } })
    end,
  }
end)
