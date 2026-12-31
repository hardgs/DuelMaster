-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(59305593, "Mistake", function(c)
  c:activate{
    range = { "set" },
    speed = 2,
    description = "Neither player can add cards from their Deck to their hand except by drawing them.",
    operation = function(g)
      -- resolves from the printed card text
    end,
  }
end)
