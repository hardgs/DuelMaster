-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(12183332, "Card Shuffle", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 1,
    description = "Pay 300 Life Points to use this card's effect. Shuffle either your or your opponent's Deck. You can only use this effect during your turn, once per turn.",
    operation = function(g)
      -- resolves from the printed card text
    end,
  }
end)
