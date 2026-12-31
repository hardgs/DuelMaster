-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(80159717, "Dragunity Knight - Trident", function(c)
  c:ignition{
    range = { "monster" },
    speed = 1,
    description = "Once per turn, you can send up to 3 cards you control to the Graveyard to look at your opponent's Extra Deck and send an equal number of cards from there to the Graveyard.",
    operation = function(g)
      kit.op(g, { op = "toGrave", sel = { t = "cards", who = "me", where = "field", filter = {}, n = { min = 1, max = 3 } } })
      kit.op(g, { op = "toGrave", sel = { t = "cards", who = "both", where = "field", filter = {}, n = { min = 1, max = 1 } } })
    end,
  }
end)
