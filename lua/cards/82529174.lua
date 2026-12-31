-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(82529174, "Ray of Hope", function(c)
  c:activate{
    range = { "set" },
    speed = 2,
    description = "Add 2 LIGHT monsters from your Graveyard to your Deck and shuffle it.",
    operation = function(g)
      -- resolves from the printed card text
    end,
  }
end)
