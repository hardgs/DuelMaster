-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(70278545, "Pot of Generosity", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 1,
    description = "Return 2 cards from your hand to your Deck. Then shuffle your Deck.",
    operation = function(g)
      -- resolves from the printed card text
    end,
  }
end)
