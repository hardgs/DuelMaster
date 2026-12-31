-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(36995273, "Degenerate Circuit", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 1,
    description = "The controller of this card pays 500 Life Points during each of their Standby Phases (this is not optional). Monster Cards that would be returned from the field to the hand are removed from play instead.",
    operation = function(g)
      -- resolves from the printed card text
    end,
  }
end)
