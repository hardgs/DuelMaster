-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(22454453, "Jar of Generosity", function(c)
  c:activate{
    range = { "set" },
    speed = 2,
    description = "Place 1 card from your hand on either the top or bottom of the Deck.",
    operation = function(g)
      -- resolves from the printed card text
    end,
  }
end)
