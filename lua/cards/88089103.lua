-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(88089103, "The Graveyard in the Fourth Dimension", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 1,
    description = "Add 2 \"LV\" monsters from your Graveyard to your Deck and shuffle it.",
    operation = function(g)
      -- resolves from the printed card text
    end,
  }
end)
