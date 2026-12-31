-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(31849106, "Different Dimension Ground", function(c)
  c:activate{
    range = { "set" },
    speed = 2,
    description = "This turn, any monster sent to the GY is banished instead.",
    operation = function(g)
      -- resolves from the printed card text
    end,
  }
end)
