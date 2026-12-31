-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(27564031, "Malefic World", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 1,
    description = "While this card is face-up on the field, you can activate this effect instead of conducting a normal draw during your Draw Phase. Choose 3 \"Malefic\" cards from your Deck and have your opponent pick 1 of them at random to add to your hand. Shuffle the rest back into your Deck.",
    operation = function(g)
      -- resolves from the printed card text
    end,
  }
end)
