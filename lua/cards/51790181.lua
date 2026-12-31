-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(51790181, "Pot of Benevolence", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 1,
    description = "Select 2 cards from the Graveyard(s), and shuffle them into their owner's Deck(s). After activation, remove this card from play instead of sending it to the Graveyard. You can only activate 1 \"Pot of Benevolence\" per turn.",
    operation = function(g)
      -- resolves from the printed card text
    end,
  }
end)
