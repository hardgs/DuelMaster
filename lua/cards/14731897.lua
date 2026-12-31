-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(14731897, "Unity", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 2,
    description = "Select 1 monster on your side of the field. The DEF of the selected monster becomes equal to the combined original DEF of all face-up monsters on your side of the field, until the end of this turn.",
    operation = function(g)
      -- resolves from the printed card text
    end,
  }
end)
