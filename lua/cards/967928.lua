-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(967928, "Penalty Game!", function(c)
  c:activate{
    range = { "set" },
    speed = 2,
    description = "When your opponent has 4 cards in their hand: Activate 1 of these effects.",
    operation = function(g)
      -- effect resolves from the printed text
    end,
  }
end)
