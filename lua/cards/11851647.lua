-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(11851647, "Cupid Volley", function(c)
  c:ignition{
    range = { "monster" },
    speed = 1,
    description = "You can choose a number from 1 to 3, then send that many cards from the top of your Deck to the GY; increase this card's Level by the number of cards sent to the GY this way, until the end of this turn. If this card you control is destroyed by an opponent's card and sent to your GY: You gain 1500 LP",
    operation = function(g)
      kit.op(g, { op = "toGrave", sel = { t = "cards", who = "me", where = "deck", filter = {}, n = { min = 1, max = 1 } } })
    end,
  }
end)
