-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(4227096, "Mistaken Arrest", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 2,
    description = "Until the end of your next turn after this card resolves, neither player can add cards from their Deck to their hand except by drawing them.",
    operation = function(g)
      -- resolves from the printed card text
    end,
  }
end)
