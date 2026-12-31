-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(81172176, "Fiend Comedian", function(c)
  c:activate{
    range = { "set" },
    speed = 2,
    description = "Toss a coin and call it. If you call it right, all your opponent's cards in the Graveyard are removed from play immediately. If you call it wrong, send a number of cards equal to the cards in your opponent's Graveyard from your Deck to your Graveyard.",
    operation = function(g)
      -- resolves from the printed card text
    end,
  }
end)
