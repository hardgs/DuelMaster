-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(4542651, "Yellow Luster Shield", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 1,
    description = "Increase the DEF of all monsters on your side of the field by 300 points.",
    operation = function(g)
      -- resolves from the printed card text
    end,
  }
end)
