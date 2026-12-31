-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(27744077, "Absolute End", function(c)
  c:activate{
    range = { "set" },
    speed = 2,
    description = "Activate only during your opponent's turn. This turn, the attacks from your opponent's monsters become direct attacks.",
    operation = function(g)
      -- resolves from the printed card text
    end,
  }
end)
