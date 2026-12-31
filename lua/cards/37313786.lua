-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(37313786, "Gamble", function(c)
  c:activate{
    range = { "set" },
    speed = 2,
    description = "You can only activate this card when your opponent's hand is 6 or more cards and your hand is 2 or less. Toss a coin and call heads or tails. If you call it right, draw until your hand has 5 cards. If you call it wrong, skip your next turn.",
    operation = function(g)
      -- resolves from the printed card text
    end,
  }
end)
