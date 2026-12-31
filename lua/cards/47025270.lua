-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(47025270, "Helping Robo for Combat", function(c)
  c:ignition{
    range = { "hand" },
    description = "If this card destroys an opponent's monster by battle: Draw 1 card, then return 1 card from your hand to the bottom of the Deck.",
    operation = function(g)
      kit.op(g, { op = "draw", n = 1, who = "me" })
      kit.op(g, { op = "toDeck", sel = { t = "cards", who = "both", where = "field", filter = {}, n = { min = 1, max = 1 } }, pos = "bottom" })
    end,
  }
end)
