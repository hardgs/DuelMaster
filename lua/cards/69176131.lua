-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(69176131, "Space Cyclone", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 2,
    description = "Detach 1 Xyz Material from a monster.",
    operation = function(g)
      -- resolves from the printed card text
    end,
  }
end)
