-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(41952656, "Imairuka", function(c)
  c:ignition{
    range = { "monster" },
    description = "If this card you control is destroyed by your opponent's card and sent to your GY: Send the top card of your Deck to the GY, then, if it is a WATER monster, draw 1 card.",
    operation = function(g)
      kit.op(g, { op = "toGrave", sel = { t = "cards", who = "me", where = "deck", filter = {}, n = { min = 1, max = 1 } } })
      kit.op(g, { op = "draw", n = 1, who = "me" })
    end,
  }
end)
