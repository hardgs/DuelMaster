-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(96565487, "Blizzard Warrior", function(c)
  c:trigger{
    range = { "monster" },
    speed = 1,
    event = "summoned",
    description = "If this card destroys an opponent's monster by battle, look at the top card of their Deck, then return that card to either the top or the bottom of their Deck.",
    operation = function(g)
      -- resolves from the printed card text
    end,
  }
end)
