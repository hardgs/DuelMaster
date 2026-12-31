-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(92219931, "Simultaneous Loss", function(c)
  c:activate{
    range = { "set" },
    speed = 2,
    description = "Each player sends the top card of their Deck to the Graveyard.",
    operation = function(g)
      -- resolves from the printed card text
    end,
  }
end)
