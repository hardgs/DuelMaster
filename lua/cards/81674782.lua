-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(81674782, "Dimensional Fissure", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 1,
    description = "Any monster sent to the GY is banished instead.",
    operation = function(g)
      -- resolves from the printed card text
    end,
  }
end)
