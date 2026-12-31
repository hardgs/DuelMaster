-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(22589918, "Reload", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 2,
    description = "Add all cards in your hand to your Deck and shuffle it. Then draw the same number of cards that you added to your Deck.",
    operation = function(g)
      -- resolves from the printed card text
    end,
  }
end)
