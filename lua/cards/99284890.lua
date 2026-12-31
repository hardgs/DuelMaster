-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(99284890, "Avatar of The Pot", function(c)
  c:ignition{
    range = { "hand" },
    description = "By sending 1 \"Pot of Greed\" from your hand to the Graveyard, draw 3 cards from your Deck.",
    operation = function(g)
      kit.op(g, { op = "draw", n = 3, who = "me" })
    end,
  }
end)
