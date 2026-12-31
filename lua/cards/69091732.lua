-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(69091732, "Introduction to Gallantry", function(c)
  c:activate{
    range = { "set" },
    speed = 2,
    description = "Activate only when your opponent has 5 or more cards in their hand. Your opponent discards 1 random card.",
    operation = function(g)
      -- resolves from the printed card text
    end,
  }
end)
