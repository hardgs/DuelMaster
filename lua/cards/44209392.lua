-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(44209392, "Castle Walls", function(c)
  c:activate{
    range = { "set" },
    speed = 2,
    description = "Increase the DEF of 1 face-up monster on the field by 500 points until the end of this turn.",
    operation = function(g)
      -- resolves from the printed card text
    end,
  }
end)
