-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(81380218, "Chorus of Sanctuary", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 1,
    description = "Increase the DEF of all Defense Position monsters by 500 points.",
    operation = function(g)
      -- resolves from the printed card text
    end,
  }
end)
