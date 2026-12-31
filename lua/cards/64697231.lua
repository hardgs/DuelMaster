-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(64697231, "Trap Dustshoot", function(c)
  c:activate{
    range = { "set" },
    speed = 2,
    description = "Activate only if your opponent has 4 or more cards in their hand. Look at your opponent's hand, select 1 Monster Card in it, and return that card to its owner's Deck.",
    operation = function(g)
      -- resolves from the printed card text
    end,
  }
end)
