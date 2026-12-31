-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(42541548, "Coach Goblin", function(c)
  c:ignition{
    range = { "hand" },
    description = "While this card is face-up on your side of the field, you can return 1 Normal Monster Card in your hand to the bottom of your Deck during your End Phase to draw 1 card from your Deck.",
    operation = function(g)
      kit.op(g, { op = "toDeck", sel = { t = "cards", who = "me", where = "hand", filter = { kind = "monster", isNormal = true }, n = { min = 1, max = 1 } }, pos = "bottom" })
      kit.op(g, { op = "draw", n = 1, who = "me" })
    end,
  }
end)
