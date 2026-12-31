-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(87649699, "Naturia Ragweed", function(c)
  c:ignition{
    range = { "monster" },
    description = "When your opponent draws a card(s), except during the Draw Phase, you can send this face-up card you control to the Graveyard to draw 2 cards.",
    operation = function(g)
      kit.op(g, { op = "toGrave", sel = { t = "cards", who = "me", where = "field", filter = { faceUp = true }, n = { min = 1, max = 1 } } })
      kit.op(g, { op = "draw", n = 2, who = "me" })
    end,
  }
end)
