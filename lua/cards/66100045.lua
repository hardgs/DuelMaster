-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(66100045, "Transmigration Break", function(c)
  c:activate{
    range = { "set" },
    speed = 2,
    description = "Any cards that would be returned to the Deck from the Graveyard are removed from play instead.",
    operation = function(g)
      -- resolves from the printed card text
    end,
  }
end)
